library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Posicion_Fila is
   generic (Fila_bit_in : integer);
   Port ( --la unica entrada serán la fila que recibiré de los sensores
          distancia_pie : in std_logic_vector(Fila_bit_in-1 downto 0);
          fila_PD : out unsigned (Fila_bit_in-1 downto 0);
          fila_PI : out unsigned (Fila_bit_in-1 downto 0));
end Posicion_Fila;

architecture Behavioral of Posicion_Fila is

    signal distancia_pie_int : integer;
    --15 fila del medio de la pantalla para 640x480
    signal fila_I : integer; 
    signal fila_D : integer; 
    
begin

     distancia_pie_int <= to_integer(unsigned(distancia_pie));         
     -- Calculo de las filas
    fila_I <= 240 - (distancia_pie_int / 2) - 64;  --fila en la que esta el pie izquierdo     
    fila_D <= 480 - 64 - fila_I;                   --la posicion del derecho depende del izquierdo

    fila_PI <= to_unsigned(fila_I, fila_PI'length);
    fila_PD <= to_unsigned(fila_D, fila_PD'length);
end Behavioral;