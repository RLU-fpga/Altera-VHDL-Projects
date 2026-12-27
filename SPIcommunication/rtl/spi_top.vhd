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

        CLOCK_50M : in std_logic;
        RESET : in std_logic;

        SPI_MISO : in std_logic;

        SPI_CLOCK_1M : out std_logic := '0';
        SPI_MOSI : out std_logic := '0';
        SPI_CHIP_SELECT : out std_logic := '1'

    );

end entity spi_top;

-- Architecture (vidine logika)

architecture rtl of spi_top is

    -- Kintamieji signalai

    signal SPI_CLOCK_COUNTER : integer range 0 to SPI_CLOCK_DIVIDER := 0;
    signal SPI_CLOCK_FLAG : std_logic := '0';
    signal SPI_MOSI_DATA : std_logic_vector(SPI_MOSI_DATA_WIDTH downto 0) := (others => '0');
    signal SPI_MOSI_DATA_BIT_COUNTER : integer range 0 to SPI_MOSI_DATA_WIDTH := 0;


    -- FSM busentu tipas

    type SPI_FSM_TYPE is (ST_IDLE, ST_START, ST_STOP);
        signal SPI_FSM_STATE : SPI_FSM_TYPE := ST_IDLE;

    -- Vidiniai signalai

begin

    process (CLOCK_50M)
begin

    if rising_edge(CLOCK_50M) then

        if RESET = '1' then

            SPI_CLOCK_COUNTER <= 0;
            SPI_CLOCK_FLAG <= '0';
            SPI_CLOCK_1M <= '0';
            SPI_MOSI <= '0';
            SPI_CHIP_SELECT <= '1';
            SPI_MOSI_DATA <= (others => '0');

        else

        if SPI_CLOCK_COUNTER = SPI_CLOCK_DIVIDER then 

            SPI_CLOCK_FLAG <= '1';
            SPI_CLOCK_1M <= not SPI_CLOCK_1M;
            SPI_CLOCK_COUNTER <= 0;
        
        else 

            SPI_CLOCK_FLAG <= '0';
            SPI_CLOCK_COUNTER <= SPI_CLOCK_COUNTER + 1;
            
        end if;


        case SPI_FSM_STATE is

            -- ST_IDLE: laukimas kol bus nuleistas SPI_CHIP_SELECT signalas, tada pereinama i ST_START busenta
            when ST_IDLE =>

                if SPI_CHIP_SELECT = '0' then

                    SPI_FSM_STATE <= ST_START;
                    SPI_CLOCK_1M <= '0';

                end if;


            when ST_START =>

              if SPI_CLOCK_FLAG = '1' then

                if SPI_CLOCK_1M = '1' then

                    SPI_MOSI <= SPI_MOSI_DATA(SPI_MOSI_DATA'left);

                    SPI_MOSI_DATA_BIT_COUNTER <= SPI_MOSI_DATA_BIT_COUNTER + 1;
                
                else

                    SPI_MOSI_DATA <= SPI_MOSI_DATA(SPI_MOSI_DATA'left - 1 downto 0) & '0';
                
                end if;

                if SPI_MOSI_DATA_BIT_COUNTER = SPI_MOSI_DATA_WIDTH then

                    SPI_FSM_STATE <= ST_STOP;
                    SPI_MOSI_DATA_BIT_COUNTER <= 0;

                end if;
            
            end if;


            when ST_STOP =>

                SPI_CHIP_SELECT <= '1';
                SPI_CLOCK_1M <= '0';
                SPI_MOSI <= '0';
                SPI_FSM_STATE <= ST_IDLE;

            
            when others =>

                SPI_FSM_STATE <= ST_IDLE;
            
        end case;


    end if;
end if;

end process;

    

end architecture rtl;