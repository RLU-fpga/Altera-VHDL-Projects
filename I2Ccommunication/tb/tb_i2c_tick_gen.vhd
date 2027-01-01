library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_i2c_tick_gen is 

end entity tb_i2c_tick_gen;

architecture tb of i2c_tick_gen is 

    -- Konstantos

    constant TB_CLOCK_50M_PERIOD : time := 10 ns;

    -- Sigalai

    signal TB_CLOCK_50M : std_logic := '0';
    signal TB_RESET : std_logic := '0';

    signal TB_BUS_ACTIVE : std_logic := '0';

    signal TB_TICK_OUT : std_logic;

begin

    u_dut : entity work.i2c_tick_gen

    port map (

        CLOCK_50M => TB_CLOCK_50M,
        RESET => TB_RESET,

        I2C_BUS_ACTIVE => TB_BUS_ACTIVE,
        I2C_TICK_OUT => TB_TICK_OUT

    );

    TB_CLOCK_50M <= not TB_CLOCK_50M after TB_CLOCK_50M_PERIOD;

    stim_proc : process 
    begin

        

    end process stim_proc;

end architecture tb;