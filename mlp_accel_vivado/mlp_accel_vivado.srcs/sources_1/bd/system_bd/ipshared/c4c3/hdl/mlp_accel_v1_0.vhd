library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mlp_accel_v1_0 is
    generic (
        C_mlp_accel_DATA_WIDTH : integer := 32;
        C_mlp_accel_ADDR_WIDTH : integer := 4
    );
    port (
        -- =========================================================
        -- ? ADDED: The 6 wires to let ARM CPU write to the BRAM ?
        -- =========================================================
        ps_bram_clk  : in std_logic;
        ps_bram_rst  : in std_logic;
        ps_bram_en   : in std_logic;
        ps_bram_we   : in std_logic_vector(3 downto 0);
        ps_bram_addr : in std_logic_vector(31 downto 0);
        ps_bram_din  : in std_logic_vector(31 downto 0);

        bram_clk    : out std_logic;
        bram_rst    : out std_logic;
        bram_en     : out std_logic;
        bram_we     : out std_logic_vector(3 downto 0);
        bram_addr   : out std_logic_vector(31 downto 0);
        bram_wrdata : out std_logic_vector(31 downto 0);
        bram_rddata : in  std_logic_vector(31 downto 0);

        mlp_accel_aclk    : in std_logic;
        mlp_accel_aresetn : in std_logic;
        mlp_accel_awaddr  : in std_logic_vector(C_mlp_accel_ADDR_WIDTH-1 downto 0);
        mlp_accel_awprot  : in std_logic_vector(2 downto 0);
        mlp_accel_awvalid : in std_logic;
        mlp_accel_awready : out std_logic;
        mlp_accel_wdata   : in std_logic_vector(C_mlp_accel_DATA_WIDTH-1 downto 0);
        mlp_accel_wstrb   : in std_logic_vector((C_mlp_accel_DATA_WIDTH/8)-1 downto 0);
        mlp_accel_wvalid  : in std_logic;
        mlp_accel_wready  : out std_logic;
        mlp_accel_bresp   : out std_logic_vector(1 downto 0);
        mlp_accel_bvalid  : out std_logic;
        mlp_accel_bready  : in std_logic;
        mlp_accel_araddr  : in std_logic_vector(C_mlp_accel_ADDR_WIDTH-1 downto 0);
        mlp_accel_arprot  : in std_logic_vector(2 downto 0);
        mlp_accel_arvalid : in std_logic;
        mlp_accel_arready : out std_logic;
        mlp_accel_rdata   : out std_logic_vector(C_mlp_accel_DATA_WIDTH-1 downto 0);
        mlp_accel_rresp   : out std_logic_vector(1 downto 0);
        mlp_accel_rvalid  : out std_logic;
        mlp_accel_rready  : in std_logic
    );
end mlp_accel_v1_0;

architecture arch_imp of mlp_accel_v1_0 is

    component mlp_accel_v1_0_mlp_accel
        generic (
            C_S_AXI_DATA_WIDTH : integer := 32;
            C_S_AXI_ADDR_WIDTH : integer := 4  
        );
        port (
            -- ? ADDED inside component ?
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
    end component;

begin

    accel_inst : mlp_accel_v1_0_mlp_accel
    generic map (
        C_S_AXI_DATA_WIDTH => C_mlp_accel_DATA_WIDTH,
        C_S_AXI_ADDR_WIDTH => C_mlp_accel_ADDR_WIDTH
    )
    port map (
        -- ? MAPPED to the inner component ?
        ps_bram_clk  => ps_bram_clk,
        ps_bram_rst  => ps_bram_rst,
        ps_bram_en   => ps_bram_en,
        ps_bram_we   => ps_bram_we,
        ps_bram_addr => ps_bram_addr,
        ps_bram_din  => ps_bram_din,

        BRAM_CLK    => bram_clk,
        BRAM_RST    => bram_rst,
        BRAM_EN     => bram_en,
        BRAM_WE     => bram_we,
        BRAM_ADDR   => bram_addr,
        BRAM_WRDATA => bram_wrdata,
        BRAM_RDDATA => bram_rddata,
        S_AXI_ACLK    => mlp_accel_aclk,
        S_AXI_ARESETN => mlp_accel_aresetn,
        S_AXI_AWADDR  => mlp_accel_awaddr,
        S_AXI_AWPROT  => mlp_accel_awprot,
        S_AXI_AWVALID => mlp_accel_awvalid,
        S_AXI_AWREADY => mlp_accel_awready,
        S_AXI_WDATA   => mlp_accel_wdata,
        S_AXI_WSTRB   => mlp_accel_wstrb,
        S_AXI_WVALID  => mlp_accel_wvalid,
        S_AXI_WREADY  => mlp_accel_wready,
        S_AXI_BRESP   => mlp_accel_bresp,
        S_AXI_BVALID  => mlp_accel_bvalid,
        S_AXI_BREADY  => mlp_accel_bready,
        S_AXI_ARADDR  => mlp_accel_araddr,
        S_AXI_ARPROT  => mlp_accel_arprot,
        S_AXI_ARVALID => mlp_accel_arvalid,
        S_AXI_ARREADY => mlp_accel_arready,
        S_AXI_RDATA   => mlp_accel_rdata,
        S_AXI_RRESP   => mlp_accel_rresp,
        S_AXI_RVALID  => mlp_accel_rvalid,
        S_AXI_RREADY  => mlp_accel_rready
    );

end arch_imp;