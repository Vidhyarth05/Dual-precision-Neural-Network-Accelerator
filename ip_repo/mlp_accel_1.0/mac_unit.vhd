----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.01.2026 15:37:40
-- Design Name: 
-- Module Name: mac_unit - rtl
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mac_unit is
    port (
        clk      : in  std_logic;
        rstn     : in  std_logic;
        en       : in  std_logic;

        -- Precision select
        -- 0 = INT8
        -- 1 = INT16
        mode     : in  std_logic;

        -- Inputs (provided as 16-bit signed)
        x_in     : in  signed(15 downto 0);
        w_in     : in  signed(15 downto 0);

        -- Wide accumulator interface
        acc_in   : in  signed(39 downto 0);
        acc_out  : out signed(39 downto 0)
    );
end mac_unit;

architecture rtl of mac_unit is

    -- Truncated inputs for INT8 mode
    signal x8  : signed(7 downto 0);
    signal w8  : signed(7 downto 0);

    -- Multiply results
    signal mul8   : signed(15 downto 0);
    signal mul16  : signed(31 downto 0);

    -- Selected multiply result (aligned to accumulator)
    signal mul_sel : signed(39 downto 0);

begin

    -- INT8 truncation
    x8 <= x_in(7 downto 0);
    w8 <= w_in(7 downto 0);

    -- Parallel multipliers (synthesizer will optimize)
    mul8  <= resize(x8, 16)  * resize(w8, 16);
    mul16 <= resize(x_in, 32) * resize(w_in, 32);

    -- Precision select
    process(all)
    begin
        if mode = '0' then
            -- INT8 mode
            mul_sel <= resize(mul8, 40);
        else
            -- INT16 mode
            mul_sel <= resize(mul16, 40);
        end if;
    end process;

    -- Accumulate
    process(clk)
    begin
        if rising_edge(clk) then
            if rstn = '0' then
                acc_out <= (others => '0');
            elsif en = '1' then
                acc_out <= acc_in + mul_sel;
            end if;
        end if;
    end process;

end rtl;

