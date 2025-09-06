library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Minima_pisada is
    generic ( Col_bit_in : integer); 
    Port (columna_pos_PI : in unsigned(Col_bit_in-1 downto 0);
          columna_pos_PD : in unsigned(Col_bit_in-1 downto 0);
          sep_pisada : in std_logic_vector(Col_bit_in-1 downto 0);
          resultado_PI : out unsigned(Col_bit_in-1 downto 0);
          resultado_PD : out unsigned(Col_bit_in-1 downto 0));
end Minima_pisada;

architecture Behavioral of Minima_pisada is
    signal cuenta_cols_PI: signed(Col_bit_in-1 downto 0);
    signal cuenta_cols_PD: signed(Col_bit_in-1 downto 0);
begin
    cuenta_cols_PI <= signed(std_logic_vector(columna_pos_PI)) - to_signed(128, Col_bit_in) - signed(shift_left(unsigned(sep_pisada),1));
    cuenta_cols_PD <= signed(std_logic_vector(columna_pos_PD)) - to_signed(128, Col_bit_in) - signed(shift_left(unsigned(sep_pisada),1));  
    
    resultado_PI <= columna_pos_PI when (cuenta_cols_PI(9) = '1')  else unsigned(cuenta_cols_PI);
    resultado_PD <= columna_pos_PD when (cuenta_cols_PD(9) = '1')  else unsigned(cuenta_cols_PD);

end Behavioral;
