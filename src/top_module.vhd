
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top_module is
    generic (
        CLKS_PER_BIT : integer := 10
    );
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        tx_start : in  std_logic;
        tx_data  : in  std_logic_vector(7 downto 0);
        rx_data  : out std_logic_vector(7 downto 0);
        rx_done  : out std_logic;
        tx_busy  : out std_logic
    );
end top_module;

architecture Structural of top_module is

    signal serial_line : std_logic;

begin

    transmitter : entity work.uart_tx
        generic map (
            CLKS_PER_BIT => CLKS_PER_BIT
        )
        port map (
            clk      => clk,
            reset    => reset,
            tx_start => tx_start,
            tx_data  => tx_data,
            tx       => serial_line,
            tx_busy  => tx_busy
        );

    receiver : entity work.uart_rx
        generic map (
            CLKS_PER_BIT => CLKS_PER_BIT
        )
        port map (
            clk     => clk,
            reset   => reset,
            rx      => serial_line,
            rx_data => rx_data,
            rx_done => rx_done
        );

end Structural;
