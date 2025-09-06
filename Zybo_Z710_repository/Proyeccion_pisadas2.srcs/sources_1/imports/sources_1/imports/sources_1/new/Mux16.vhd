library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Mux16 is
    generic (Col_bit_mem : integer;
             Fila_bit_mem : integer);
    Port ( Sel : in STD_LOGIC_VECTOR(Fila_bit_mem-1 downto 0);
           A : in STD_LOGIC_VECTOR (Col_bit_mem-1 downto 0);
           Z : out STD_LOGIC);
end Mux16;

architecture Behavioral of Mux16 is

begin

Z <= A(15) when Sel = "0000" else
     A(14) when Sel = "0001" else
     A(13) when Sel = "0010" else
     A(12) when Sel = "0011" else
     A(11) when Sel = "0100" else
     A(10) when Sel = "0101" else
     A(9) when Sel = "0110" else
     A(8) when Sel = "0111" else
     A(7) when Sel = "1000" else
     A(6) when Sel = "1001" else
     A(5) when Sel = "1010" else
     A(4) when Sel = "1011" else
     A(3) when Sel = "1100" else
     A(2) when Sel = "1101" else
     A(1) when Sel = "1110" else
     A(0) when Sel = "1111";

end Behavioral;