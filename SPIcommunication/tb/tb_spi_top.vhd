library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_spi_top is

end entity tb_spi_top;

architecture tb of tb_spi_top is

    -- Konstantos
    constant TB_CLOCK_50M_PERIOD : time := 10 ns;
    constant TB_DATA_WIDTH : integer := 7;

    -- Signalai

    signal TB_CLOCK_50M : std_logic := '0';
    signal TB_RESET : std_logic := '0';


    signal TB_DATA_IN : std_logic_vector(TB_DATA_WIDTH downto 0) := (others => '0');
    signal TB_TRANSFER_FLAG : std_logic := '0';

    signal TB_MISO_SIGNAL : std_logic_vector(TB_DATA_WIDTH downto 0) := "11001010";

    signal TB_SPI_MISO : std_logic := '0';
    signal TB_SPI_MOSI : std_logic;
    signal TB_SPI_CLOCK_1M : std_logic;
    signal TB_SPI_CHIP_SELECT : std_logic;
    
begin

    u_dut : entity work.spi_top
    generic map (

        SPI_MOSI_DATA_WIDTH => TB_DATA_WIDTH

    )
    port map (

        CLOCK_50M => TB_CLOCK_50M,
        RESET => TB_RESET,

        DATA_IN => TB_DATA_IN,
        TRANSFER_FLAG => TB_TRANSFER_FLAG,

        SPI_MISO => TB_SPI_MISO,
        SPI_MOSI => TB_SPI_MOSI,
        SPI_CLOCK_1M => TB_SPI_CLOCK_1M,
        SPI_CHIP_SELECT => TB_SPI_CHIP_SELECT
    );

    TB_CLOCK_50M <= not TB_CLOCK_50M after TB_CLOCK_50M_PERIOD;

    stim_proc : process
    begin

        TB_RESET <= '1';

        wait for 10 * TB_CLOCK_50M_PERIOD;

        wait until rising_edge(TB_CLOCK_50M);
        TB_RESET <= '0';

        wait until rising_edge(TB_CLOCK_50M);
        TB_DATA_IN <= "11001100";

        TB_TRANSFER_FLAG <= '1';

        wait for 2 * TB_CLOCK_50M_PERIOD;
 
            
        TB_TRANSFER_FLAG <= '0';

        wait for 20 * TB_CLOCK_50M_PERIOD;

        wait;
    end process stim_proc;

    slave_proc : process
    begin

        for i in TB_DATA_WIDTH downto 0 loop

            
            TB_SPI_MISO <= TB_MISO_SIGNAL(TB_MISO_SIGNAL'left);
            TB_MISO_SIGNAL <= TB_MISO_SIGNAL(TB_DATA_WIDTH - 1 downto 0) & '0';

            wait until falling_edge(TB_SPI_CLOCK_1M);

        end loop;

        wait;
        
    end process slave_proc;

end architecture tb;