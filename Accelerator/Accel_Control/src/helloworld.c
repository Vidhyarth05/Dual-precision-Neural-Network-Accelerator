#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "xtime_l.h"

#define ACCEL_BASE      XPAR_MLP_ACCEL_0_MLP_ACCEL_BASEADDR
#define INPUT_BRAM_BASE 0x40000000

#define REG_CTRL        (ACCEL_BASE + 0x00)
#define REG_RESULT      (ACCEL_BASE + 0x04)
#define REG_READ_IDX    (ACCEL_BASE + 0x08)

#define CMD_START       0x01
#define STATUS_DONE     0x02
#define MODE_INT8       0x00
#define MODE_INT16      0x04
#define LAYER_SEL       0x00

#define INPUT_DIM       784
#define NUM_CLASSES     10

// 85% Confidence Threshold for Adaptive Switching
#define CONF_THRESHOLD  0.85f

// EXACT SCALES
#define INPUT_SCALE_8   0.0078740157f
#define W_SCALE_8       0.0073776034f
#define INPUT_SCALE_16  (1.0f / 127.0f) // Asymmetric quantization scale
#define W_SCALE_16      0.0000285945f

uint8_t input_pixels[INPUT_DIM];
int32_t hw_logits[NUM_CLASSES];
int32_t extracted_biases[NUM_CLASSES];
int32_t corrected_biases[NUM_CLASSES];

int16_t dummy_sw_weights[NUM_CLASSES][INPUT_DIM];

void load_hw_input_scaled() {
    for (int i = 0; i < INPUT_DIM; i++) {
        float x = (float)input_pixels[i];
        int32_t q = (int32_t)((x / 255.0f) * 127.0f); // Bounded to 127 for both modes

        if (q >  127) q =  127;
        if (q < -128) q = -128;

        // Mirrored packing works perfectly for both INT8 and INT16 paths
        uint16_t q_16 = (uint16_t)(int16_t)q;
        uint32_t q_32 = ((uint32_t)q_16 << 16) | (uint32_t)q_16;

        Xil_Out32(INPUT_BRAM_BASE + (i * 4), q_32);
    }
    Xil_DCacheFlushRange(INPUT_BRAM_BASE, INPUT_DIM * 4);
}

void run_hw_inference(uint32_t mode_flag) {
    Xil_Out32(REG_CTRL, CMD_START | mode_flag | LAYER_SEL);
    while ((Xil_In32(REG_CTRL) & STATUS_DONE) == 0);

    for (int i = 0; i < NUM_CLASSES; i++) {
        Xil_Out32(REG_READ_IDX, (u32)i);
        volatile u32 fence = Xil_In32(REG_READ_IDX);
        (void)fence;
        hw_logits[i] = (int32_t)Xil_In32(REG_RESULT);
    }
    Xil_Out32(REG_CTRL, 0x00);
}

void run_sw_inference_benchmark() {
    volatile int32_t dummy_out = 0;
    for (int i = 0; i < NUM_CLASSES; i++) {
        int32_t acc = 0;
        for (int j = 0; j < INPUT_DIM; j++) {
            acc += (int32_t)input_pixels[j] * (int32_t)dummy_sw_weights[i][j];
        }
        dummy_out = acc;
    }
}

float calculate_softmax(float combined_scale, int *out_pred) {
    float real_logits[NUM_CLASSES];
    float max_logit = -1e30f;

    for (int i = 0; i < NUM_CLASSES; i++) {
        real_logits[i] = (float)hw_logits[i] * combined_scale;
        if (real_logits[i] > max_logit) max_logit = real_logits[i];
    }

    float sum = 0.0f;
    float probs[NUM_CLASSES];
    for (int i = 0; i < NUM_CLASSES; i++) {
        probs[i] = expf(real_logits[i] - max_logit);
        sum += probs[i];
    }

    float max_conf = 0.0f;
    *out_pred = 0;
    for (int i = 0; i < NUM_CLASSES; i++) {
        probs[i] /= sum;
        if (probs[i] > max_conf) {
            max_conf = probs[i];
            *out_pred = i;
        }
    }
    return max_conf;
}

int main() {
    init_platform();

    for(int i=0; i<NUM_CLASSES; i++){
        for(int j=0; j<INPUT_DIM; j++){
            dummy_sw_weights[i][j] = (int16_t)(((i+j) % 32767) - 16384);
        }
    }

    // --- ZERO CALIBRATION FOR INT16 ---
    for(int i=0; i<INPUT_DIM; i++) input_pixels[i] = 0;
    load_hw_input_scaled();
    run_hw_inference(MODE_INT16);
    for(int i=0; i<NUM_CLASSES; i++) {
        extracted_biases[i] = hw_logits[i];
        corrected_biases[i] = (int32_t)(extracted_biases[i] * (127.0f / 32767.0f));
    }

    xil_printf("READY\r\n");

    while (1) {
        uint8_t sync[4] = {0, 0, 0, 0};
        while (!(sync[0] == 0xAA && sync[1] == 0xBB && sync[2] == 0xCC && sync[3] == 0xDD)) {
            sync[0] = sync[1]; sync[1] = sync[2]; sync[2] = sync[3]; sync[3] = inbyte();
        }

        for (int i = 0; i < INPUT_DIM; i++) input_pixels[i] = inbyte();
        uint8_t true_label = inbyte();

        load_hw_input_scaled();
        XTime tStart, tEnd;
        u32 total_sw_cyc = 0;
        u32 total_hw_cyc = 0;

        // ==========================================
        // PHASE 1: FAST INT8 PASS
        // ==========================================
        XTime_GetTime(&tStart); run_sw_inference_benchmark(); XTime_GetTime(&tEnd);
        total_sw_cyc += (u32)((2 * (tEnd - tStart)) & 0xFFFFFFFF);

        XTime_GetTime(&tStart); run_hw_inference(MODE_INT8); XTime_GetTime(&tEnd);
        total_hw_cyc += (u32)((2 * (tEnd - tStart)) & 0xFFFFFFFF);

        int final_pred;
        float confidence = calculate_softmax((INPUT_SCALE_8 * W_SCALE_8), &final_pred);
        const char* mode_used = "INT8_FAST";

        // ==========================================
        // PHASE 2: ADAPTIVE INT16 PASS (If confused)
        // ==========================================
        if (confidence < CONF_THRESHOLD) {
            mode_used = "INT16_ADAPTIVE";

            XTime_GetTime(&tStart); run_sw_inference_benchmark(); XTime_GetTime(&tEnd);
            total_sw_cyc += (u32)((2 * (tEnd - tStart)) & 0xFFFFFFFF);

            XTime_GetTime(&tStart); run_hw_inference(MODE_INT16); XTime_GetTime(&tEnd);
            total_hw_cyc += (u32)((2 * (tEnd - tStart)) & 0xFFFFFFFF);

            // Apply Bias Patch
            for (int i = 0; i < NUM_CLASSES; i++) {
                hw_logits[i] = hw_logits[i] - extracted_biases[i] + corrected_biases[i];
            }
            confidence = calculate_softmax((INPUT_SCALE_16 * W_SCALE_16), &final_pred);
        }

        printf("RESULT:%d,%s,%.2f,%lu,%lu\r\n", final_pred, mode_used, confidence, total_sw_cyc, total_hw_cyc);
    }

    cleanup_platform();
    return 0;
}
