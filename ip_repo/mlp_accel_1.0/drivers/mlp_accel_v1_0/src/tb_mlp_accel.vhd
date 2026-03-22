library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mlp_accel is
end tb_mlp_accel;

architecture behavior of tb_mlp_accel is

    -- Component Declaration for the Unit Under Test (UUT)
    component mlp_accel_v1_0_mlp_accel
    generic (
        C_S_AXI_DATA_WIDTH : integer := 32;
        C_S_AXI_ADDR_WIDTH : integer := 4
    );
    port (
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
    end component;

    -- Inputs
    signal clk     : std_logic := '0';
    signal reset_n : std_logic := '0';
    
    -- AXI Signals (Virtual Wires)
    signal awaddr  : std_logic_vector(3 downto 0) := (others => '0');
    signal awvalid : std_logic := '0';
    signal wdata   : std_logic_vector(31 downto 0) := (others => '0');
    signal wvalid  : std_logic := '0';
    signal bready  : std_logic := '0';
    signal araddr  : std_logic_vector(3 downto 0) := (others => '0');
    signal arvalid : std_logic := '0';
    signal rready  : std_logic := '0';
    
    -- Outputs
    signal awready : std_logic;
    signal wready  : std_logic;
    signal bvalid  : std_logic;
    signal bresp   : std_logic_vector(1 downto 0);
    signal arready : std_logic;
    signal rvalid  : std_logic;
    signal rdata   : std_logic_vector(31 downto 0);
    signal rresp   : std_logic_vector(1 downto 0);

    -- Clock period definitions
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: mlp_accel_v1_0_mlp_accel
    port map (
        S_AXI_ACLK    => clk,
        S_AXI_ARESETN => reset_n,
        S_AXI_AWADDR  => awaddr,
        S_AXI_AWPROT  => "000",
        S_AXI_AWVALID => awvalid,
        S_AXI_AWREADY => awready,
        S_AXI_WDATA   => wdata,
        S_AXI_WSTRB   => "1111", -- Enable all bytes
        S_AXI_WVALID  => wvalid,
        S_AXI_WREADY  => wready,
        S_AXI_BRESP   => bresp,
        S_AXI_BVALID  => bvalid,
        S_AXI_BREADY  => bready,
        S_AXI_ARADDR  => araddr,
        S_AXI_ARPROT  => "000",
        S_AXI_ARVALID => arvalid,
        S_AXI_ARREADY => arready,
        S_AXI_RDATA   => rdata,
        S_AXI_RRESP   => rresp,
        S_AXI_RVALID  => rvalid,
        S_AXI_RREADY  => rready
    );

    -- Clock process
    clk_process :process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    -- Stimulus process (The "Virtual ARM")
    stim_proc: process
    begin		
        -- 1. Hold Reset
        reset_n <= '0';
        wait for 100 ns;	
        reset_n <= '1';
        wait for clk_period*10;

        -- -----------------------------------------------------
        -- STEP 2: Write Input Data = 10 (to Reg 2 / Address 0x8)
        -- -----------------------------------------------------
        awaddr <= x"8"; wdata <= std_logic_vector(to_unsigned(10, 32));
        awvalid <= '1'; wvalid <= '1'; bready <= '1';
        wait until (awready = '1' and wready = '1'); -- Wait for handshake
        wait for clk_period;
        awvalid <= '0'; wvalid <= '0'; bready <= '0';
        wait for clk_period*5;

        -- -----------------------------------------------------
        -- STEP 3: Write Weight Data = 5 (to Reg 3 / Address 0xC)
        -- -----------------------------------------------------
        awaddr <= x"C"; wdata <= std_logic_vector(to_unsigned(5, 32));
        awvalid <= '1'; wvalid <= '1'; bready <= '1';
        wait until (awready = '1' and wready = '1');
        wait for clk_period;
        awvalid <= '0'; wvalid <= '0'; bready <= '0';
        wait for clk_period*5;

        -- -----------------------------------------------------
        -- STEP 4: Write START Command (to Reg 0 / Address 0x0)
        -- Bit 0 = '1' (Start), Bit 2 = '0' (INT8 Mode)
        -- -----------------------------------------------------
        awaddr <= x"0"; wdata <= x"00000001"; 
        awvalid <= '1'; wvalid <= '1'; bready <= '1';
        wait until (awready = '1' and wready = '1');
        wait for clk_period;
        awvalid <= '0'; wvalid <= '0'; bready <= '0';

        -- -----------------------------------------------------
        -- STEP 5: Wait for FSM to Compute
        -- -----------------------------------------------------
        -- We expect it to run for ~4-6 clock cycles. Let's wait 20 to be safe.
        wait for clk_period * 20;

        -- -----------------------------------------------------
        -- STEP 6: Read Result (from Reg 1 / Address 0x4)
        -- -----------------------------------------------------
        araddr <= x"4"; 
        arvalid <= '1'; rready <= '1';
        wait until (arready = '1' and rvalid = '1');
        
        -- Check the result! (10 * 5 * 4 loops = 200)
        -- The waveform should show rdata = 200 (or C8 in Hex)
        wait for clk_period;
        arvalid <= '0'; rready <= '0';

        wait; -- End Simulation
    end process;

end behavior;