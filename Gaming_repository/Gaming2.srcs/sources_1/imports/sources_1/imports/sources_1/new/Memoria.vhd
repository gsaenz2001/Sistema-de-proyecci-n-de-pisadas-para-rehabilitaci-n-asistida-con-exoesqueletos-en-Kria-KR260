library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;

entity Memoria is
  generic (Col_bit_mem : integer;
           Fila_bit_mem : integer);
  port ( clk  : in  std_logic;  
         addr_pisada : in  std_logic_vector(Fila_bit_mem-1 downto 0);
         dout_pisada : out std_logic_vector(Col_bit_mem-1 downto 0));
end Memoria;


architecture Behavioral of Memoria is
  signal addr_int_pisada  : natural range 0 to (2**Fila_bit_mem)-1;
  signal shift_count : integer range 0 to Col_bit_mem-1 := 0; -- Contador de desplazamiento

  type memostruct is array (natural range<>) of std_logic_vector(Col_bit_mem-1 downto 0);
  constant filaimg : memostruct := (
       "0000000000000001",
       "0000000000011000",
       "0000000000111100",
       "0000000001111110",
       "0011000011111110",
       "0111111111111111",
       "1111111111111111",
       "1111111111111111",
       "1111111111111111",
       "1111111111111111",
       "1111111111111110",
       "1111111111111110",
       "1111111111111100",
       "0111111111111000",
       "0011100111100000",
       "0000000000000000"
       );

begin

  addr_int_pisada <= TO_INTEGER(unsigned(addr_pisada));

  P_ROM: process (clk)
  begin
    if clk'event and clk='1' then
      dout_pisada <= filaimg(addr_int_pisada);
    end if;
  end process;
  

end Behavioral;