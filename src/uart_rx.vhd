
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uart_rx is
    generic (
        CLKS_PER_BIT : integer := 10
    );
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        rx        : in  std_logic;
        rx_data   : out std_logic_vector(7 downto 0);
        rx_done   : out std_logic
    );
end uart_rx;

architecture Behavioral of uart_rx is

    type state_type is (IDLE, START, DATA, STOP);
    signal state : state_type := IDLE;

    signal clk_count : integer range 0 to CLKS_PER_BIT - 1 := 0;
    signal bit_index : integer range 0 to 7 := 0;
    signal data_reg  : std_logic_vector(7 downto 0) := (others => '0');

begin

    process(clk, reset)
    begin
        if reset = '1' then
            state <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            data_reg <= (others => '0');
            rx_data <= (others => '0');
            rx_done <= '0';

        elsif rising_edge(clk) then

            rx_done <= '0';

            case state is

                when IDLE =>
                    clk_count <= 0;
                    bit_index <= 0;

                    if rx = '0' then
                        state <= START;
                    end if;

                when START =>
                    if clk_count = (CLKS_PER_BIT - 1) / 2 then
                        if rx = '0' then
                            clk_count <= 0;
                            state <= DATA;
                        else
                            state <= IDLE;
                        end if;
                    else
                        clk_count <= clk_count + 1;
                    end if;

                when DATA =>
                    if clk_count = CLKS_PER_BIT - 1 then
                        clk_count <= 0;
                        data_reg(bit_index) <= rx;

                        if bit_index = 7 then
                            bit_index <= 0;
                            state <= STOP;
                        else
                            bit_index <= bit_index + 1;
                        end if;
                    else
                        clk_count <= clk_count + 1;
                    end if;

                when STOP =>
                    if clk_count = CLKS_PER_BIT - 1 then
                        clk_count <= 0;
                        rx_data <= data_reg;
                        rx_done <= '1';
                        state <= IDLE;
                    else
                        clk_count <= clk_count + 1;
                    end if;

            end case;
        end if;
    end process;

end Behavioral;
