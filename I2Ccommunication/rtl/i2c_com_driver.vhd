library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity i2c_com_driver is 

    generic (

    I2C_BIT_LENGHT : integer := 7; 
    I2C_TICK_LENGHT : integer := 3

    );

    port (

        CLOCK_50M : in std_logic;
        RESET : in std_logic;

        I2C_BUS_ACTIVE : out std_logic;
        I2C_TICK_IN : in std_logic;

        I2C_SDA : inout std_logic;
        I2C_SCL : inout std_logic;

        I2C_BUS_BUSSY : out std_logic;

        I2C_RX : out std_logic;
        I2C_TX : in std_logic;

        I2C_MASTER_READY_FLAG : in std_logic

    );

end entity i2c_com_driver;

architecture rtl of i2c_com_driver is 

    signal I2C_TICK_COUNTER : integer range 0 to I2C_TICK_LENGHT;
    signal I2C_BIT_COUNTER : integer range 0 to I2C_BIT_LENGHT;

    -- FSM busenos 

    type I2C_FSM_TYPE is (ST_IDLE, ST_M_COM, ST_P_COM, ST_WRITE, ST_READ);
        signal I2C_FSM_STATE : I2C_FSM_TYPE := ST_IDLE;

begin

i2c_com_driver_proc : process (CLOCK_50M)
begin

if rising_edge(CLOCK_50M) then

    if RESET = '1' then

        I2C_BIT_COUNTER <= 0;
        I2C_TICK_COUNTER <= 0;
        
        I2C_FSM_STATE <= ST_IDLE;

        I2C_SDA <= 'H'; 
        I2C_SCL <= 'H'; 

    else 

        case I2C_FSM_STATE is 

            when ST_IDLE => 

            if I2C_SDA = '0' then

                I2C_BUS_BUSSY <= '1';
                
                I2C_FSM_STATE <= ST_P_COM;
            
            elsif I2C_MASTER_READY_FLAG = '1' then 

                I2C_BUS_ACTIVE <= '1';
                
                I2C_FSM_STATE <= ST_M_COM;

            else 

            I2C_SCL <= 'H';
            I2C_SDA <= 'H';

            end if;

            when ST_P_COM => 


            when ST_M_COM => 

            if I2C_TICK_IN = '1' then

                I2C_TICK_COUNTER <= I2C_TICK_COUNTER + 1;

                if I2C_TICK_COUNTER = 0 then

                    I2C_SDA <= '0'; 

                elsif I2C_TICK_COUNTER = 1 then

                elsif I2C_TICK_COUNTER = 2 then

                    I2C_SCL <= '0'; 

                elsif I2C_TICK_COUNTER = 3 then

                else

                end if;

            else

            end if;



        end case; 



    end if;

end if;

end process i2c_com_driver_proc;
end architecture rtl;