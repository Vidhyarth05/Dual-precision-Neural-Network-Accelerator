library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mac_unit is
    port (
        clk         : in  std_logic;
        rst_n       : in  std_logic;
        en          : in  std_logic;
        clr_acc     : in  std_logic;
        mode        : in  std_logic; -- 0=INT8 (Low Precision), 1=INT16 (Full)
        
        data_in     : in  std_logic_vector(15 downto 0);
        weight_in   : in  std_logic_vector(15 downto 0);
        bias_in     : in  std_logic_vector(31 downto 0);
        
        mac_out     : out std_logic_vector(31 downto 0)
    );
end mac_unit;

architecture rtl of mac_unit is

    signal signed_data   : signed(15 downto 0);
    signal signed_weight : signed(15 downto 0);
    signal signed_bias   : signed(31 downto 0);
    
    signal operand_a     : signed(15 downto 0);
    signal operand_b     : signed(15 downto 0);
    
    signal mult_res      : signed(31 downto 0);
    signal accumulator   : signed(31 downto 0);

begin

    signed_data   <= signed(data_in);
    signed_weight <= signed(weight_in);
    signed_bias   <= signed(bias_in);

    process(mode, signed_data, signed_weight)
    begin
        if mode = '1' then
            -- INT16: Full Precision - use all 16 bits
            operand_a <= signed_data;
            operand_b <= signed_weight;
        else
            -- INT8: Sign-extend lower 8 bits to 16 bits
            operand_a <= resize(signed(signed_data(7 downto 0)), 16);
            operand_b <= resize(signed(signed_weight(7 downto 0)), 16);
        end if;
    end process;

    -- Combinational Multiplication
    process(operand_a, operand_b)
    begin
        mult_res <= operand_a * operand_b;
    end process;

    -- =========================================================
    -- FIX 1: clr_acc and en are now MUTUALLY EXCLUSIVE with priority.
    -- Previously: if clr_acc and en were both high at loop_counter=0,
    --   the bias would be loaded AND the garbage mult_res would be added
    --   in the same cycle (or the FSM's clr could race with the en signal).
    -- Now:  clr_acc has highest priority (loads bias),
    --       then en (accumulate), otherwise hold.
    -- The FSM must ensure clr_acc pulses for exactly 1 cycle at the
    -- START of each neuron (loop_counter=1 after BRAM latency), and
    -- en goes high only AFTER clr_acc goes low.
    -- =========================================================
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                accumulator <= (others => '0');
            else
                if clr_acc = '1' then
                    accumulator <= signed_bias;  -- Load bias (clr_acc has priority)
                elsif en = '1' then
                    accumulator <= accumulator + mult_res;  -- Accumulate
                end if;
                -- If neither clr_acc nor en: hold accumulator value
            end if;
        end if;
    end process;

    mac_out <= std_logic_vector(accumulator);

end rtl;