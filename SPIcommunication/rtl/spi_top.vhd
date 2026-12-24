-- Bibliotekos (Visada failo virsuje)

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entity (isore: parametrai, ir portai)

entity spi_top is

    generic (

    DATA_WIDTH : positive := 8

    );

    port (

        clk : in std_logic;
        rst : in std_logic;
        spi_miso : in std_logic;
        spi_mosi : out std_logic

    );

end entity spi_top;

-- Architecture (vidine logika)

architecture rtl of spi_top is

    -- Kintamieji signalai

    -- FSM busentu tipas

    -- Vidiniai signalai

begin

    

end architecture rtl;