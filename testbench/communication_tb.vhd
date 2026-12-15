
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity communication_tb is
end communication_tb;

architecture Simulation of communication_tb is

    constant CLK_PERIOD : time := 10 ns;

    signal clk      : std_logic := '0';
    signal reset    : std_logic := '1';
    signal tx_start : std_logic := '0';
    signal tx_data  : std_logic_vector(7 downto 0) := (others => '0');
    signal rx_data  : std_logic_vector(7 downto 0);
    signal rx_done  : std_logic;
    signal tx_busy  : std_logic;

begin

    clk <= not clk after CLK_PERIOD / 2;

    DUT : entity work.top_module
        generic map (
            CLKS_PER_BIT => 10
        )
        port map (
            clk      => clk,
            reset    => reset,
            tx_start => tx_start,
            tx_data  => tx_data,
            rx_data  => rx_data,
            rx_done  => rx_done,
            tx_busy  => tx_busy
        );

    stimulus : process
    begin
        reset <= '1';
        wait for 100 ns;
        wait until falling_edge(clk);
        reset <= '0';

        wait until falling_edge(clk);
        tx_data <= x"41";
        tx_start <= '1';

        wait until falling_edge(clk);
        tx_start <= '0';

        wait until rx_done = '1';
        wait for 1 ns;

        assert rx_data = x"41"
            report "UART DATA ERROR"
            severity error;

        report "UART DATA RECEIVED SUCCESSFULLY"
            severity note;

        wait;
    end process;

end Simulation;
