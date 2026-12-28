library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_spi_top is

end entity tb_spi_top;

architecture tb of tb_spi_top is

    -- Konstantos
    constant TB_CLOCK_50M_PERIOD : time := 20 ns;
    constant TB_DATA_WIDTH : integer := 7;

    -- Signalai
    signal TB_CLOCK_50M : std_logic := '0';
    signal TB_RESET : std_logic := '0';
    signal TB_SPI_MOSI : std_logic := '0';
    signal TB_SPI_MOSI_DATA : std_logic_vector(TB_DATA_WIDTH downto 0) := (others => '0');
    signal TB_SPI_CHIP_SELECT : std_logic := '1';
    signal TB_SPI_CLOCK_1M : std_logic := '0';



begin

    u_dut : entity work.spi_top
    generic map (

        SPI_MOSI_DATA_WIDTH => TB_DATA_WIDTH

    )
    port map (

        CLOCK_50M => TB_CLOCK_50M,
        RESET => TB_RESET,

        SPI_MISO => '0',

        SPI_MOSI => TB_SPI_MOSI,
        SPI_CLOCK_1M => TB_SPI_CLOCK_1M,
        SPI_CHIP_SELECT => TB_SPI_CHIP_SELECT
    );

    TB_CLOCK_50M <= not TB_CLOCK_50M after TB_CLOCK_50M_PERIOD / 2;

    stim_proc : process
    begin
        TB_RESET <= '1';
        wait for 5 * TB_CLOCK_50M_PERIOD;
        wait until rising_edge(TB_CLOCK_50M);
        TB_RESET <= '0';

        wait until rising_edge(TB_CLOCK_50M);
        TB_SPI_MOSI_DATA <= "10101010";
        TB_SPI_CHIP_SELECT <= '0';

        wait for 10 * TB_CLOCK_50M_PERIOD;

        wait;
    end process stim_proc;

    


end architecture tb;