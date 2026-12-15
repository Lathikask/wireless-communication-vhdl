
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uart_tx is
    generic (
        CLKS_PER_BIT : integer := 10
    );
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        tx_start : in  std_logic;
        tx_data  : in  std_logic_vector(7 downto 0);
        tx       : out std_logic;
        tx_busy  : out std_logic
    );
end uart_tx;

architecture Behavioral of uart_tx is

    type state_type is (IDLE, START, DATA, STOP);
    signal state : state_type := IDLE;

    signal clk_count : integer range 0 to CLKS_PER_BIT - 1 := 0;
    signal bit_index : integer range 0 to 7 := 0;
    signal data_reg  : std_logic_vector(7 downto 0);
    signal tx_reg    : std_logic := '1';

begin

    tx <= tx_reg;
    tx_busy <= '0' when state = IDLE else '1';

    process(clk, reset)
    begin
        if reset = '1' then
            state <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            tx_reg <= '1';

        elsif rising_edge(clk) then

            case state is

                when IDLE =>
                    tx_reg <= '1';
                    clk_count <= 0;
                    bit_index <= 0;

                    if tx_start = '1' then
                        data_reg <= tx_data;
                        state <= START;
                    end if;

                when START =>
                    tx_reg <= '0';

                    if clk_count = CLKS_PER_BIT - 1 then
                        clk_count <= 0;
                        state <= DATA;
                        tx_reg <= data_reg(0);
                    else
                        clk_count <= clk_count + 1;
                    end if;

                when DATA =>
                    if clk_count = CLKS_PER_BIT - 1 then
                        clk_count <= 0;

                        if bit_index = 7 then
                            state <= STOP;
                            tx_reg <= '1';
                        else
                            bit_index <= bit_index + 1;
                            tx_reg <= data_reg(bit_index + 1);
                        end if;
                    else
                        clk_count <= clk_count + 1;
                    end if;

                when STOP =>
                    tx_reg <= '1';

                    if clk_count = CLKS_PER_BIT - 1 then
                        clk_count <= 0;
                        state <= IDLE;
                    else
                        clk_count <= clk_count + 1;
                    end if;

            end case;
        end if;
    end process;

end Behavioral;
