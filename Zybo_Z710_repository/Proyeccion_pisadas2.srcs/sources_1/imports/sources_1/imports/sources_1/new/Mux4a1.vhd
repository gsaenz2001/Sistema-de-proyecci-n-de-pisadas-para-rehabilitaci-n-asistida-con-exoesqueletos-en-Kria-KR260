library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Mux4a1 is
  Port ( fondo,color_PD,color_PI : in std_logic_vector(11 downto 0);
         Sel : in STD_LOGIC_VECTOR (1 downto 0);
         Z : out STD_LOGIC_VECTOR (11 downto 0));
end Mux4a1;

architecture Behavioral of Mux4a1 is

begin
    with Sel select 
        Z <= fondo when "00",
             color_PD when "01",
             color_PI when "10",
             fondo when "11",
             fondo when others;

end Behavioral;
