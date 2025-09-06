library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Definicion del componente
entity Conta_Hsync is
    Port ( cols : in unsigned (9 downto 0);
           hsync : out STD_LOGIC;
           pxl_visible : out STD_LOGIC);
end Conta_Hsync;

architecture Behavioral of Conta_Hsync is
--Señales intermedias y constantes

begin

-- Señales de salida del componente 
    hsync <= '1' when cols < 656 or cols > 751 else '0';
    pxl_visible <= '1' when cols < 640 else '0';

end Behavioral;