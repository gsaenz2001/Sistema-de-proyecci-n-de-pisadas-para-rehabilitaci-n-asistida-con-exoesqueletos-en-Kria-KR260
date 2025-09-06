library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Definicion del componente
entity Conta_Vsync is
    Port ( filas : in unsigned(9 downto 0);
           vsync : out STD_LOGIC;
           line_visible : out STD_LOGIC);
end Conta_Vsync;

architecture Behavioral of Conta_Vsync is
-- Señales intermedias y constantes

begin
-- Declaracion del process de funcionamiento

-- Señales de salida del componente 
    vsync <= '1' when filas < 490 or filas > 491 else '0';  
    line_visible <= '1' when filas < 480 else '0';        
    
end Behavioral;
