library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entity 

-- Happy new years

entity i2c_tick_gen is 

    generic (

     I2C_TICK_MAX_COUNT: integer := 124 -- standart communication speed 100khz  faster internal tick rate 400khz

    );

    port (

        CLOCK_50M : in std_logic;
        RESET : in std_logic;

        I2C_BUS_ACTIVE : in std_logic;

        I2C_TICK_OUT : out std_logic

    );

end entity i2c_tick_gen;

-- Architecture

architecture rtl of i2c_tick_gen is 

    signal I2C_TICK_COUNTER : integer range 0 to I2C_TICK_MAX_COUNT := 0;

begin

i2c_tick_gen_proc : process (CLOCK_50M)
begin

    if rising_edge(CLOCK_50M) then

        if RESET = '1' then

            I2C_TICK_COUNTER <= 0;
            I2C_TICK_OUT     <= '0';

        else

            if I2C_BUS_ACTIVE = '1' then
 
                if I2C_TICK_COUNTER = I2C_TICK_MAX_COUNT then

                    I2C_TICK_OUT        <= '1';
                    I2C_TICK_COUNTER    <= 0;

                else 

                    I2C_TICK_OUT        <= '0';
                    I2C_TICK_COUNTER    <= I2C_TICK_COUNTER + 1;

                end if;

            else 

                I2C_TICK_COUNTER <= 0;
                I2C_TICK_OUT     <= '0';

            end if;

        end if;

    end if;

end process i2c_tick_gen_proc;
end architecture rtl;