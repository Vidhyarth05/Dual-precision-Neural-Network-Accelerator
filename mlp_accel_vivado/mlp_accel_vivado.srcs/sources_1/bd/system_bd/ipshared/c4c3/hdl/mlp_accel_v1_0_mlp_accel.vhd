library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- =============================================================================
-- FIXES APPLIED TO THIS FILE:
--
-- FIX 1: ADDR_WIDTH mismatch
--   Changed C_S_AXI_ADDR_WIDTH default from 5 to 4 to match the wrapper.
--   The wrapper passes C_mlp_accel_ADDR_WIDTH=4 via generic map.
--   With ADDR_LSB=2 and OPT_MEM_ADDR_BITS=1, we need bits [3:2] => 4-bit addr is correct.
--
-- FIX 2: BRAM Read Latency (THE PRIMARY ACCURACY BUG)
--   Block RAMs have 1-cycle read latency. The old code drove an address on
--   cycle N and tried to use the data on cycle N - but data isn't valid until N+1.
--   Fix: The FSM now uses a 3-phase approach per neuron:
--     - loop_counter=0: Assert s_mac_clr, present bias address. MAC loads garbage.
--     - loop_counter=1: s_mac_clr fires (bias BRAM data NOW valid from addr presented at cycle 0).
--                       Present weight[0] and input[0] address.
--     - loop_counter=2..785: s_mac_en fires. Data from previous address is valid.
--     - loop_counter=786: Final pipeline flush. Store result.
--   This means each neuron takes 787 cycles (1 clr + 1 addr setup + 784 mac + 1 flush).
--
-- FIX 3: Weight and Bias Base Addresses corrected for 1-Layer (784->10) network.
--   Old code had multi-layer addresses (100352, 200704, etc.) which are WRONG
--   for a single-layer network trained in the Python script.
--   Python generates:
--     - INT8 weights:  784*10 = 7840 words  starting at address 0
--     - INT16 weights: 784*10 = 7840 words  starting at address 7840
--     - INT8 biases:   10 words starting at address 0
--     - INT16 biases:  10 words starting at address 10
--   Only "when 00" (layer 1) base addresses are used. Others are zeroed/unused.
--
-- FIX 4: Bias BRAM base address is now mode-dependent.
--   INT8  biases: addresses 0-9
--   INT16 biases: addresses 10-19
--   Old code always used address 0 for bias regardless of mode.
--
-- FIX 5: FSM result capture timing.
--   Old code captured s_mac_out at loop_counter=785 but s_mac_out is the
--   accumulator value BEFORE the last add (registered output has 1-cycle lag).
--   Fix: capture at loop_counter=786 after the final accumulation has settled.
-- =============================================================================

entity mlp_accel_v1_0_mlp_accel is
    generic (
        C_S_AXI_DATA_WIDTH : integer := 32;
        -- FIX 1: Changed from 5 to 4 to match wrapper's C_mlp_accel_ADDR_WIDTH=4
        C_S_AXI_ADDR_WIDTH : integer := 4
    );
    port (
    
        ps_bram_clk  : in std_logic;
        ps_bram_rst  : in std_logic;
        ps_bram_en   : in std_logic;
        ps_bram_we   : in std_logic_vector(3 downto 0);
        ps_bram_addr : in std_logic_vector(31 downto 0);
        ps_bram_din  : in std_logic_vector(31 downto 0);
        
        BRAM_CLK    : out std_logic;
        BRAM_RST    : out std_logic;
        BRAM_EN     : out std_logic;
        BRAM_WE     : out std_logic_vector(3 downto 0);
        BRAM_ADDR   : out std_logic_vector(31 downto 0);
        BRAM_WRDATA : out std_logic_vector(31 downto 0);
        BRAM_RDDATA : in  std_logic_vector(31 downto 0);

        S_AXI_ACLK    : in std_logic;
        S_AXI_ARESETN : in std_logic;
        S_AXI_AWADDR  : in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_AWPROT  : in std_logic_vector(2 downto 0);
        S_AXI_AWVALID : in std_logic;
        S_AXI_AWREADY : out std_logic;
        S_AXI_WDATA   : in std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_WSTRB   : in std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
        S_AXI_WVALID  : in std_logic;
        S_AXI_WREADY  : out std_logic;
        S_AXI_BRESP   : out std_logic_vector(1 downto 0);
        S_AXI_BVALID  : out std_logic;
        S_AXI_BREADY  : in std_logic;
        S_AXI_ARADDR  : in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_ARPROT  : in std_logic_vector(2 downto 0);
        S_AXI_ARVALID : in std_logic;
        S_AXI_ARREADY : out std_logic;
        S_AXI_RDATA   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_RRESP   : out std_logic_vector(1 downto 0);
        S_AXI_RVALID  : out std_logic;
        S_AXI_RREADY  : in std_logic
    );
end mlp_accel_v1_0_mlp_accel;

architecture arch_imp of mlp_accel_v1_0_mlp_accel is

    -- AXI Signals
    signal axi_awaddr  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    signal axi_awready : std_logic;
    signal axi_wready  : std_logic;
    signal axi_bresp   : std_logic_vector(1 downto 0);
    signal axi_bvalid  : std_logic;
    signal axi_araddr  : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    signal axi_arready : std_logic;
    signal axi_rdata   : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal axi_rresp   : std_logic_vector(1 downto 0);
    signal axi_rvalid  : std_logic;

    -- With C_S_AXI_ADDR_WIDTH=4:
    --   ADDR_LSB = (32/32)+1 = 2  (byte offset bits, since we're 32-bit aligned)
    --   OPT_MEM_ADDR_BITS = 1     (gives us 2 register select bits => 4 registers)
    --   Register select = addr[3:2]
    constant ADDR_LSB          : integer := (C_S_AXI_DATA_WIDTH/32) + 1;
    constant OPT_MEM_ADDR_BITS : integer := 1;

    signal slv_reg0     : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal slv_reg1     : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal slv_reg2     : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal slv_reg3     : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal slv_reg_rden : std_logic;
    signal slv_reg_wren : std_logic;
    signal reg_data_out : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal byte_index   : integer;
    signal aw_en        : std_logic;

    type state_type is (IDLE, COMPUTE, DONE_STATE);
    signal current_state : state_type;

    -- FIX 2: loop_counter now goes to 787 (0..786 inclusive) per neuron.
    --   cycle 0:   assert clr_acc, present bias addr. BRAM outputs stale data (ignored).
    --   cycle 1:   clr_acc fires: bias BRAM data valid => MAC accumulator = bias.
    --              Present weight[0]/input[0] address.
    --   cycle 2:   en fires: weight[0]/input[0] data valid from BRAM.
    --   ...
    --   cycle 785: en fires: weight[783]/input[783] data valid.
    --   cycle 786: en=0. Pipeline flush. Result is captured from MAC output.
    signal loop_counter   : integer range 0 to 787;
    signal neuron_counter : integer range 0 to 9 := 0;

    signal s_done_flag  : std_logic;
    signal s_start_cmd  : std_logic;

    signal s_mac_out  : std_logic_vector(31 downto 0);
    signal s_mac_en   : std_logic;
    signal s_mac_clr  : std_logic;
    signal s_mac_mode : std_logic;

    -- FIX 3: Addresses recalculated for 1-layer 784->10 network.
    --   weight_base_addr is a word index into the weight BRAM.
    --   bias_base_addr   is a word index into the bias   BRAM.
    signal weight_base_addr : unsigned(13 downto 0);
    signal bias_base_addr   : unsigned(4 downto 0);   -- FIX: 5-bit matches BRAM IP
    signal weight_addr_full : std_logic_vector(13 downto 0);
    signal bias_addr        : std_logic_vector(4 downto 0);  -- FIX: 5-bit matches BRAM IP

    signal input_data  : std_logic_vector(15 downto 0);
    signal weight_data : std_logic_vector(15 downto 0);
    signal bias_data   : std_logic_vector(31 downto 0);

    -- FIX 2: We need a 1-cycle delayed loop counter to address BRAM
    -- (present address one cycle early so data is valid when needed)
    -- The address presented to BRAM at time T gives data at T+1.
    -- So weight/input address = loop_counter - 1 (the "next" index we want).
    -- Handled inline in the address logic below.

    type result_array is array (0 to 9) of std_logic_vector(31 downto 0);
    signal results_buffer : result_array := (others => (others => '0'));

    signal result_read_index : integer range 0 to 9;

    component weight_bram
    PORT (
        clka  : IN STD_LOGIC;
        wea   : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
        addra : IN STD_LOGIC_VECTOR(13 DOWNTO 0);  -- FIX: 14-bit matches Vivado BRAM IP
        dina  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
        clkb  : IN STD_LOGIC;
        web   : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
        addrb : IN STD_LOGIC_VECTOR(13 DOWNTO 0);  -- FIX: 14-bit matches Vivado BRAM IP
        dinb  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
        doutb : OUT STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
    end component;

    component bias_bram
    PORT (
        clka  : IN STD_LOGIC;
        wea   : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
        addra : IN STD_LOGIC_VECTOR(4 DOWNTO 0);  -- FIX: 5-bit (ceil(log2(20))=5)
        dina  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        clkb  : IN STD_LOGIC;
        web   : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
        addrb : IN STD_LOGIC_VECTOR(4 DOWNTO 0);  -- FIX: 5-bit matches BRAM IP
        dinb  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        doutb : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
    end component;

    component mac_unit is
        port (
            clk       : in  std_logic;
            rst_n     : in  std_logic;
            en        : in  std_logic;
            clr_acc   : in  std_logic;
            mode      : in  std_logic;
            data_in   : in  std_logic_vector(15 downto 0);
            weight_in : in  std_logic_vector(15 downto 0);
            bias_in   : in  std_logic_vector(31 downto 0);
            mac_out   : out std_logic_vector(31 downto 0)
        );
    end component;

begin

    -- =========================================================================
    -- AXI SLAVE INTERFACE (unchanged from working reference)
    -- =========================================================================

    S_AXI_AWREADY <= axi_awready;
    S_AXI_WREADY  <= axi_wready;
    S_AXI_BRESP   <= axi_bresp;
    S_AXI_BVALID  <= axi_bvalid;
    S_AXI_ARREADY <= axi_arready;
    S_AXI_RDATA   <= axi_rdata;
    S_AXI_RRESP   <= axi_rresp;
    S_AXI_RVALID  <= axi_rvalid;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_awready <= '0';
                aw_en <= '1';
            else
                if (axi_awready = '0' and S_AXI_AWVALID = '1' and S_AXI_WVALID = '1' and aw_en = '1') then
                    axi_awready <= '1';
                    aw_en <= '0';
                elsif (S_AXI_BREADY = '1' and axi_bvalid = '1') then
                    aw_en <= '1';
                    axi_awready <= '0';
                else
                    axi_awready <= '0';
                end if;
            end if;
        end if;
    end process;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_awaddr <= (others => '0');
            else
                if (axi_awready = '0' and S_AXI_AWVALID = '1' and S_AXI_WVALID = '1' and aw_en = '1') then
                    axi_awaddr <= S_AXI_AWADDR;
                end if;
            end if;
        end if;
    end process;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_wready <= '0';
            else
                if (axi_wready = '0' and S_AXI_WVALID = '1' and S_AXI_AWVALID = '1' and aw_en = '1') then
                    axi_wready <= '1';
                else
                    axi_wready <= '0';
                end if;
            end if;
        end if;
    end process;

    slv_reg_wren <= axi_wready and S_AXI_WVALID and axi_awready and S_AXI_AWVALID;

    process (S_AXI_ACLK)
    variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                slv_reg0 <= (others => '0');
                slv_reg1 <= (others => '0');
                slv_reg2 <= (others => '0');
                slv_reg3 <= (others => '0');
            else
                loc_addr := axi_awaddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
                if (slv_reg_wren = '1') then
                    case loc_addr is
                        when "00" =>
                            for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
                                if (S_AXI_WSTRB(byte_index) = '1') then
                                    slv_reg0(byte_index*8+7 downto byte_index*8) <= S_AXI_WDATA(byte_index*8+7 downto byte_index*8);
                                end if;
                            end loop;
                        when "01" =>
                            null; -- Read only
                        when "10" =>
                            for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
                                if (S_AXI_WSTRB(byte_index) = '1') then
                                    slv_reg2(byte_index*8+7 downto byte_index*8) <= S_AXI_WDATA(byte_index*8+7 downto byte_index*8);
                                end if;
                            end loop;
                        when "11" =>
                            for byte_index in 0 to (C_S_AXI_DATA_WIDTH/8-1) loop
                                if (S_AXI_WSTRB(byte_index) = '1') then
                                    slv_reg3(byte_index*8+7 downto byte_index*8) <= S_AXI_WDATA(byte_index*8+7 downto byte_index*8);
                                end if;
                            end loop;
                        when others =>
                            null;
                    end case;
                end if;
            end if;
        end if;
    end process;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_bvalid <= '0';
                axi_bresp  <= "00";
            else
                if (axi_awready = '1' and S_AXI_AWVALID = '1' and axi_wready = '1' and S_AXI_WVALID = '1' and axi_bvalid = '0') then
                    axi_bvalid <= '1';
                    axi_bresp  <= "00";
                elsif (S_AXI_BREADY = '1' and axi_bvalid = '1') then
                    axi_bvalid <= '0';
                end if;
            end if;
        end if;
    end process;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_arready <= '0';
                axi_araddr  <= (others => '1');
            else
                if (axi_arready = '0' and S_AXI_ARVALID = '1') then
                    axi_arready <= '1';
                    axi_araddr  <= S_AXI_ARADDR;
                else
                    axi_arready <= '0';
                end if;
            end if;
        end if;
    end process;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_rvalid <= '0';
                axi_rresp  <= "00";
            else
                if (axi_arready = '1' and S_AXI_ARVALID = '1' and axi_rvalid = '0') then
                    axi_rvalid <= '1';
                    axi_rresp  <= "00";
                elsif (axi_rvalid = '1' and S_AXI_RREADY = '1') then
                    axi_rvalid <= '0';
                end if;
            end if;
        end if;
    end process;

    slv_reg_rden <= axi_arready and S_AXI_ARVALID and (not axi_rvalid);

    result_read_index <= to_integer(unsigned(slv_reg2(3 downto 0)));

    process (slv_reg0, results_buffer, result_read_index, slv_reg2, slv_reg3, axi_araddr, s_done_flag)
    variable loc_addr : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    begin
        loc_addr := axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
        case loc_addr is
            when "00" =>
                -- Bit 1 = done flag, Bit 0 = start cmd (echoed back)
                reg_data_out <= slv_reg0(31 downto 2) & s_done_flag & slv_reg0(0);
            when "01" =>
                if result_read_index <= 9 then
                    reg_data_out <= results_buffer(result_read_index);
                else
                    reg_data_out <= (others => '0');
                end if;
            when "10" =>
                reg_data_out <= slv_reg2;
            when "11" =>
                reg_data_out <= slv_reg3;
            when others =>
                reg_data_out <= (others => '0');
        end case;
    end process;

    process (S_AXI_ACLK) is
    begin
        if (rising_edge(S_AXI_ACLK)) then
            if (S_AXI_ARESETN = '0') then
                axi_rdata <= (others => '0');
            else
                if (slv_reg_rden = '1') then
                    axi_rdata <= reg_data_out;
                end if;
            end if;
        end if;
    end process;

    -- =========================================================================
    -- USER LOGIC: CONTROL SIGNALS FROM AXI REGISTERS
    -- =========================================================================
    s_start_cmd <= slv_reg0(0);
    s_mac_mode  <= slv_reg0(2);  -- Bit 2: 0=INT8, 1=INT16
    -- Bits [4:3] = layer select (only "00" used for 1-layer network)

    -- =========================================================================
    -- FIX 3 + FIX 4: Corrected Base Addresses for 1-Layer 784->10 Network
    --
    -- Python COE layout (word addresses, 0-indexed):
    --   Weight BRAM:
    --     INT8  weights: words 0     .. 7839   (784*10 = 7840 words)
    --     INT16 weights: words 7840  .. 15679  (784*10 = 7840 words)
    --
    --   Bias BRAM:
    --     INT8  biases:  words 0  .. 9   (10 neurons)
    --     INT16 biases:  words 10 .. 19  (10 neurons)
    --
    -- IMPORTANT: Only "when 00" matters for your 1-layer design.
    -- =========================================================================
    process(s_mac_mode)
    begin
        case s_mac_mode is
            when '0' => -- INT8 mode
                weight_base_addr <= to_unsigned(0, 14);
                bias_base_addr   <= to_unsigned(0, 5);   -- FIX: 5-bit
            when others => -- INT16 mode
                weight_base_addr <= to_unsigned(7840, 14);
                bias_base_addr   <= to_unsigned(10, 5);  -- FIX: 5-bit (10 < 32 ?)
        end case;
    end process;

    -- =========================================================================
    -- FIX 2: BRAM-Latency-Aware Address Driving
    --
    -- The BRAM output is valid ONE CYCLE after the address is presented.
    -- We present the address for loop index (loop_counter - 1) so the data
    -- for index (loop_counter - 1) is available when loop_counter ticks.
    --
    -- Timeline per neuron:
    --   loop_counter=0: Present bias_addr (neuron_counter).
    --                   Assert s_mac_clr='1'.
    --                   BRAM starts fetching bias[neuron_counter].
    --   loop_counter=1: bias_data is NOW VALID => MAC loads it (clr_acc).
    --                   Present weight_addr for input[0]/weight[0].
    --                   s_mac_clr='0', s_mac_en='0' (guard cycle).
    --   loop_counter=2: input[0]/weight[0] valid. s_mac_en='1'. Accumulate.
    --                   Present addr for input[1]/weight[1].
    --   ...
    --   loop_counter=785: input[783]/weight[783] valid. s_mac_en='1'. Last add.
    --   loop_counter=786: All done. s_mac_en='0'. Capture result.
    --
    -- The weight/input address index = loop_counter - 2 (for loop_counter >= 2).
    -- For loop_counter=1: present index 0 (first weight/input).
    -- We achieve this by using (loop_counter - 1) as the array offset when
    -- loop_counter >= 1:
    --   addr_index = loop_counter - 1
    --   When loop_counter=1 => addr_index=0 => address for weight[0]/input[0]
    --   When loop_counter=2 => addr_index=1 => but data[0] just became valid, so we mac it
    -- =========================================================================

    -- Input BRAM address: byte address = index * 4
    -- Present address for (loop_counter - 1) so data is ready at loop_counter.
    -- At loop_counter=0: use addr 0 (doesn't matter, we're loading bias this cycle)
    -- At loop_counter>=1: present addr (loop_counter-1)*4
    BRAM_ADDR <= std_logic_vector(to_unsigned((loop_counter - 1) * 4, 32)) 
                 when (loop_counter >= 1 and loop_counter <= 784) 
                 else (others => '0');
                 
    

    BRAM_CLK <= S_AXI_ACLK;
    BRAM_RST <= not S_AXI_ARESETN;
    BRAM_EN  <= '1';
    BRAM_WE  <= (others => '0');
    BRAM_WRDATA <= (others => '0');

    -- Input data mux (sign-extend for INT8)
    process(s_mac_mode, BRAM_RDDATA)
    begin
        if s_mac_mode = '1' then
            input_data <= BRAM_RDDATA(15 downto 0);
        else
            input_data <= std_logic_vector(resize(signed(BRAM_RDDATA(7 downto 0)), 16));
        end if;
    end process;

    -- Weight address: base + (neuron * 784) + current_input_index
    -- Current input index when loop_counter=N (N>=2) is (N-2), but we present
    -- address (N-1) so data is ready at N. Hence addr = base + neuron*784 + (loop_counter-1).
    -- At loop_counter=0,1: present index 0 (harmless, MAC is in clr phase)
    weight_addr_full <= std_logic_vector(
        weight_base_addr + to_unsigned(neuron_counter * 784, 14) + to_unsigned(loop_counter - 1, 14)
    ) when (loop_counter >= 1 and loop_counter <= 784)
    else std_logic_vector(weight_base_addr + to_unsigned(neuron_counter * 784, 14));

    -- Bias address: base + neuron index (presented at loop_counter=0, valid at loop_counter=1)
    bias_addr <= std_logic_vector(bias_base_addr + to_unsigned(neuron_counter, 5));

    -- =========================================================================
    -- FIX 2: Corrected FSM with BRAM latency accounted for
    -- =========================================================================
    process(S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                current_state  <= IDLE;
                loop_counter   <= 0;
                neuron_counter <= 0;
                s_done_flag    <= '0';
                s_mac_en       <= '0';
                s_mac_clr      <= '0';
                results_buffer <= (others => (others => '0'));
            else
                case current_state is

                    -- ----------------------------------------------------------
                    when IDLE =>
                        s_done_flag    <= '0';
                        s_mac_en       <= '0';
                        s_mac_clr      <= '0';
                        loop_counter   <= 0;
                        neuron_counter <= 0;

                        if s_start_cmd = '1' then
                            current_state <= COMPUTE;
                        end if;

                    -- ----------------------------------------------------------
                    -- ----------------------------------------------------------
                    when COMPUTE =>
                        -- Phase 0: Request Bias
                        if loop_counter = 0 then
                            s_mac_clr <= '1';
                            s_mac_en  <= '0';
                        -- Phase 1: Bias loaded, request Index 0
                        elsif loop_counter = 1 then
                            s_mac_clr <= '0';
                            s_mac_en  <= '1'; -- MUST enable here so it's physically 1 at lc=2
                        -- Phase 2..784: Accumulating
                        elsif loop_counter >= 2 and loop_counter <= 784 then
                            s_mac_clr <= '0';
                            s_mac_en  <= '1';
                        -- Phase 785: Final accumulation finishes
                        elsif loop_counter = 785 then
                            s_mac_clr <= '0';
                            s_mac_en  <= '0'; -- Disable so it holds the final value
                        -- Phase 786: Hold and Capture
                        else 
                            s_mac_clr <= '0';
                            s_mac_en  <= '0';
                        end if;

                        -- Loop counter advance and Result Capture
                        if loop_counter < 786 then
                            loop_counter <= loop_counter + 1;
                        else
                            results_buffer(neuron_counter) <= s_mac_out;
                            loop_counter <= 0;

                            if neuron_counter < 9 then
                                neuron_counter <= neuron_counter + 1;
                            else
                                neuron_counter <= 0;
                                current_state  <= DONE_STATE;
                            end if;
                        end if;

                    -- ----------------------------------------------------------
                    when DONE_STATE =>
                        s_done_flag <= '1';
                        s_mac_en    <= '0';
                        s_mac_clr   <= '0';
                        if s_start_cmd = '0' then
                            current_state <= IDLE;
                        end if;

                end case;
            end if;
        end if;
    end process;

    -- =========================================================================
    -- PORT MAPS
    -- =========================================================================

    u_weight_mem : weight_bram
    port map (
        clka  => S_AXI_ACLK, wea => "0", addra => (others => '0'), dina => (others => '0'),
        clkb  => S_AXI_ACLK, web => "0", addrb => weight_addr_full, dinb => (others => '0'),
        doutb => weight_data
    );

    u_bias_mem : bias_bram
    port map (
        clka  => S_AXI_ACLK, wea => "0", addra => (others => '0'), dina => (others => '0'),
        clkb  => S_AXI_ACLK, web => "0", addrb => bias_addr, dinb => (others => '0'),
        doutb => bias_data
    );

    u_mac_inst : mac_unit
    port map (
        clk       => S_AXI_ACLK,
        rst_n     => S_AXI_ARESETN,
        en        => s_mac_en,
        clr_acc   => s_mac_clr,
        mode      => s_mac_mode,
        data_in   => input_data,
        weight_in => weight_data,
        bias_in   => bias_data,
        mac_out   => s_mac_out
    );

end arch_imp;