library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mac_unit is
    port (
        clk         : in  std_logic;
        rst_n       : in  std_logic;
        en          : in  std_logic; -- Enable signal (Start)
        clr_acc     : in  std_logic; -- Clear accumulator
        mode        : in  std_logic; -- '0' = INT8, '1' = INT16
        data_in     : in  std_logic_vector(15 downto 0);
        weight_in   : in  std_logic_vector(15 downto 0);
        bias_in     : in  std_logic_vector(31 downto 0); -- New Bias Input
        mac_out     : out std_logic_vector(31 downto 0)
    );
end mac_unit;

architecture rtl of mac_unit is
    -- Expanded to 48 bits to handle INT16 accumulation without overflow
    signal s_acc_reg    : signed(47 downto 0);
    signal s_mult_res   : signed(31 downto 0);
begin

    process(clk, rst_n)
        variable v_op1 : signed(15 downto 0);
        variable v_op2 : signed(15 downto 0);
    begin
        if rst_n = '0' then
            s_acc_reg <= (others => '0');
            s_mult_res <= (others => '0');
        elsif rising_edge(clk) then
            if clr_acc = '1' then
                -- Pre-load the accumulator with the Bias value
                s_acc_reg <= resize(signed(bias_in), 48);
                s_mult_res <= (others => '0');
            elsif en = '1' then
                -- Input Precision Handling
                if mode = '0' then -- INT8 Mode
                    v_op1 := resize(signed(data_in(7 downto 0)), 16);
                    v_op2 := resize(signed(weight_in(7 downto 0)), 16);
                else -- INT16 Mode
                    v_op1 := signed(data_in);
                    v_op2 := signed(weight_in);
                end if;

                -- Multiply and Accumulate
                s_mult_res <= v_op1 * v_op2;
                s_acc_reg  <= s_acc_reg + resize(v_op1 * v_op2, 48);
            end if;
        end if;
    end process;

    -- Output remains 32-bit for AXI compatibility; 
    -- in a real model, you would apply scaling/quantization here.
    mac_out <= std_logic_vector(s_acc_reg(31 downto 0));

end rtl;