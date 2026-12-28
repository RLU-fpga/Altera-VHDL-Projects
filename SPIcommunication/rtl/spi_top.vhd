-- Bibliotekos (Visada failo virsuje)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entity (isore: parametrai, ir portai)

entity spi_top is

    generic (

    SPI_CLOCK_DIVIDER : integer := 24; -- 1M = 50M / 25
    SPI_MOSI_DATA_WIDTH : integer := 7

    );

    port (

        CLOCK_50M       : in std_logic;
        RESET           : in std_logic;

        DATA_IN         : in std_logic_vector(SPI_MOSI_DATA_WIDTH downto 0);
        TRANSFER_FLAG   : in std_logic;

        SPI_MISO        : in std_logic;
        SPI_MOSI        : out std_logic;
        SPI_CLOCK_1M    : out std_logic;
        SPI_CHIP_SELECT : out std_logic

    );

end entity spi_top;

-- Architecture (vidine logika)

architecture rtl of spi_top is

    -- Kintamieji signalai

    signal SPI_CLOCK_COUNTER : integer range 0 to SPI_CLOCK_DIVIDER := 0;
    signal SPI_DATA_IN : std_logic_vector(SPI_MOSI_DATA_WIDTH downto 0) := (others => '0');
    signal SPI_BIT_COUNTER : integer range 0 to SPI_MOSI_DATA_WIDTH := 0;



    -- FSM busentu tipas

    type SPI_FSM_TYPE is (ST_IDLE, ST_LOW, ST_HIGH, ST_END);
        signal SPI_FSM_STATE : SPI_FSM_TYPE := ST_IDLE;

    -- Vidiniai signalai

begin

    process (CLOCK_50M)
begin

    if rising_edge(CLOCK_50M) then

        if RESET = '1' then

            SPI_MOSI <= '0';
            SPI_CLOCK_1M <= '0';
            SPI_CHIP_SELECT <= '1';

            SPI_CLOCK_COUNTER <= 0;
            SPI_DATA_IN <= (others => '0');
            SPI_BIT_COUNTER <= 0;

            SPI_FSM_STATE <= ST_IDLE;



        else

            case SPI_FSM_STATE is

                when ST_IDLE =>

                if TRANSFER_FLAG = '1' then

                    SPI_CHIP_SELECT <= '0';
                    SPI_DATA_IN <= DATA_IN; -- Write DATA_IN into Internal logic so we can manipulate

                    SPI_FSM_STATE <= ST_LOW;

                end if;


                when ST_LOW =>

                    if SPI_CLOCK_COUNTER = SPI_CLOCK_DIVIDER then

                        SPI_CLOCK_COUNTER <= 0;
                        SPI_CLOCK_1M <= '1';

                        SPI_FSM_STATE <= ST_HIGH; -- rising edge signalas
                        
                        SPI_DATA_IN <= SPI_DATA_IN(SPI_MOSI_DATA_WIDTH - 1 downto 0) & SPI_MISO; -- pastumiama data kad skaitytu sviezia info


                    elsif SPI_CLOCK_COUNTER = SPI_CLOCK_DIVIDER / 2 then

                        SPI_MOSI <= SPI_DATA_IN(SPI_DATA_IN'left); -- pakeiciu mosi bita 
                        SPI_CLOCK_COUNTER <= SPI_CLOCK_COUNTER + 1;

                    else
                        
                        SPI_CLOCK_COUNTER <= SPI_CLOCK_COUNTER + 1;

                    end if;


                when ST_HIGH =>

                    if SPI_CLOCK_COUNTER = SPI_CLOCK_DIVIDER then

                        SPI_CLOCK_COUNTER <= 0;
                        SPI_CLOCK_1M <= '0';

                        SPI_FSM_STATE <= ST_LOW; -- falling edge signalas


                        if SPI_BIT_COUNTER = SPI_MOSI_DATA_WIDTH then
                            
                            SPI_BIT_COUNTER <= 0;
                            SPI_FSM_STATE <= ST_END;
                        
                        else

                            SPI_BIT_COUNTER <= SPI_BIT_COUNTER + 1;

                        end if;
                    

                    else
                        
                        SPI_CLOCK_COUNTER <= SPI_CLOCK_COUNTER + 1;
                    
                    end if;


                when ST_END =>

                    if SPI_CLOCK_COUNTER = SPI_CLOCK_DIVIDER then

                        SPI_CLOCK_COUNTER <= 0;

                        SPI_CHIP_SELECT <= '1';

                        SPI_FSM_STATE <= ST_IDLE;
                    
                    else 

                        SPI_CLOCK_COUNTER <= SPI_CLOCK_COUNTER + 1;

                    end if;

                when others =>

                    SPI_FSM_STATE <= ST_IDLE;


            end case;


    end if;
end if;

end process;

    

end architecture rtl;