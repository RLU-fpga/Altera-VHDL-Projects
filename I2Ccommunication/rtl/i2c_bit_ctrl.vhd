library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity i2c_bit_ctrl is 

    generic (

    I2C_TICK_LENGHT : integer := 79; 
    I2C_BIT_TICKS : integer := 3

    );

    port (

        CLOCK_50M : in std_logic;
        RESET : in std_logic;

        I2C_BUS_ACTIVE : in std_logic;
        I2C_TICK_IN : in std_logic

    );

end entity i2c_bit_ctrl;

architecture rtl of i2c_bit_ctrl is 

    signal I2C_


begin

i2c_bit_ctrl_proc : process (CLOCK_50M)
begin



end process i2c_bit_ctrl_proc;
end architecture rtl;