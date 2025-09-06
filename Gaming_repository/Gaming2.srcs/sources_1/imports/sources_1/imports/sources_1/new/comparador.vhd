library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparador_fila is
    Port ( A : in unsigned(9 downto 0);
           B : in unsigned(9 downto 0);
           Z : out STD_LOGIC);
end comparador_fila;

architecture Behavioral of comparador_fila is

begin

    Z <= '1' when A >= B and A < B + 64 else '0';

end Behavioral;
