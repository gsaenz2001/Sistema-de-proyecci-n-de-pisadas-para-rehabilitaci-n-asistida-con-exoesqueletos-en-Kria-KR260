library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Calculo_address is
  generic (bit_in : integer;
           bit_mem : integer;
           bit_ampliado : integer); --2 bits
  Port ( clk : in STD_LOGIC;  
         rst : in STD_LOGIC;
         fila         : in unsigned(bit_in-1 downto 0);
         fila_mov_PD  : in unsigned (bit_in-1 downto 0);
         fila_mov_PI  : in unsigned (bit_in-1 downto 0);
         address_pisada_PI : out STD_LOGIC_VECTOR(bit_mem-1 downto 0);
         address_pisada_PD : out STD_LOGIC_VECTOR(bit_mem-1 downto 0));
end Calculo_address;

architecture Behavioral of Calculo_address is

    signal cuenta_PD : signed(bit_in-1 downto 0);
    signal cuenta_PI : signed(bit_in-1 downto 0);
    signal address_PD : STD_LOGIC_VECTOR(bit_mem-1 downto 0);
    signal address_PI : STD_LOGIC_VECTOR(bit_mem-1 downto 0);

begin
    
  process(clk,rst,fila, fila_mov_PD, fila_mov_PI)
    begin
     if rst = '1' then
      cuenta_PD <= (others => '0');
      cuenta_PI <= (others => '0');
      address_PD <= (others => '0');
      address_PI <= (others => '0');
     elsif rising_edge(clk) then 
      cuenta_PD <= signed(fila(bit_in-1 downto 0)) - signed(fila_mov_PD(bit_in-1 downto 0));
      cuenta_PI <= signed(fila(bit_in-1 downto 0)) - signed(fila_mov_PI(bit_in-1 downto 0));
  
      if cuenta_PD(bit_in-1 downto bit_ampliado) >= 0 and cuenta_PD(bit_in-1 downto bit_ampliado) <= (2**bit_mem)-1 then
        address_PD <= STD_LOGIC_VECTOR(cuenta_PD(bit_ampliado+bit_mem-1 downto bit_ampliado));
      else 
        address_PD <= (others => '0');
      end if;
      
      if cuenta_PI(bit_in-1 downto bit_ampliado) >= 0 and cuenta_PI(bit_in-1 downto bit_ampliado) <= (2**bit_mem)-1 then
        address_PI <= STD_LOGIC_VECTOR(cuenta_PI(bit_ampliado+bit_mem-1 downto bit_ampliado));
      else 
        address_PI <= (others => '0');
      end if;
     end if;
  end process;
  address_pisada_PD <= address_PD;
  address_pisada_PI <= address_PI;

end Behavioral;
