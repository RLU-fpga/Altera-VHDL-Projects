library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entity 

-- Happy new years

entity i2c_tick_gen is 

    generic (

     I2C_CLOCK_DIVIDER : integer := 500 -- standart speed 100khz

    );

    port (

        CLOCK_50 : in std_logic;
        RESET : in std_logic;

        I2C_SEND_FLAG : in std_logic;

        I2C_CLOCK_OUT : out std_logic

    );

end entity i2c_tick_gen;

-- Architecture

architecture rtl of i2c_tick_gen is 

    signal I2C_CLOCK_COUNTER : integer range 0 to I2C_CLOCK_DIVIDER := 0;


    type I2C_FSM_TYPE is (ST_IDLE, ST_START, ST_LOW, ST_HIGH, ST_STOP);
        signal I2C_FSM_STATE : I2C_FSM_TYPE := ST_IDLE;



begin

i2c_tick_gen_proc : process (CLOCK_50)
begin

    if rising_edge(CLOCK_50) then

        if RESET = '1' then

            I2C_CLOCK_COUNTER <= 0;
            I2C_CLOCK_OUT     <= '1';
            I2C_FSM_STATE     <= ST_IDLE;

        else


            case I2C_FSM_STATE is 

                when ST_IDLE =>

                    I2C_CLOCK_COUNTER <= 0; 
                    I2C_CLOCK_OUT     <= '1';

                    if I2C_SEND_FLAG = '1' then

                        I2C_FSM_STATE <= ST_START;

                    end if;

                when ST_START =>

                when ST_LOW => 

                when ST_HIGH => 

                when ST_STOP =>

                when others => 

                    I2C_FSM_STATE <= ST_IDLE;

            end case;

            

        end if;

    end if;

end process i2c_tick_gen_proc;
end architecture rtl;