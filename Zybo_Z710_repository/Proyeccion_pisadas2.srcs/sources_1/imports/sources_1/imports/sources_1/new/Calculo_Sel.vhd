library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Calculo_Sel is
  generic (bit_in : integer;
           bit_mem : integer;
           bit_ampliado : integer);
  Port ( col         : in unsigned(bit_in-1 downto 0);
         col_mov_PD  : in unsigned (bit_in-1 downto 0);
         col_mov_PI  : in unsigned (bit_in-1 downto 0);
         sel_pisada_PD : out STD_LOGIC_VECTOR(bit_mem-1 downto 0);
         sel_pisada_PI : out STD_LOGIC_VECTOR(bit_mem-1 downto 0);
         Fin_col_PD : out STD_LOGIC;
         Fin_col_PI : out STD_LOGIC);
end Calculo_Sel;

architecture Behavioral of Calculo_Sel is

    signal cuenta_PD : signed(bit_in-1 downto 0);
    signal cuenta_PI : signed(bit_in-1 downto 0);
    signal selector_PD : STD_LOGIC_VECTOR(bit_mem-1 downto 0);
    signal selector_PI : STD_LOGIC_VECTOR(bit_mem-1 downto 0);

begin
    
  process(col, col_mov_PD, col_mov_PI)
  begin

    cuenta_PD <= signed(col(bit_in-1 downto 0)) - signed(col_mov_PD(bit_in-1 downto 0));
    cuenta_PI <= signed(col(bit_in-1 downto 0)) - signed(col_mov_PI(bit_in-1 downto 0));

    if cuenta_PD(bit_in-1 downto bit_ampliado) >= -((2**bit_mem)-1) and cuenta_PD(bit_in-1 downto bit_ampliado) <= 0 then
      selector_PD <= STD_LOGIC_VECTOR(cuenta_PD(bit_ampliado+bit_mem-1 downto bit_ampliado));
    else 
      selector_PD <= (others => '0');
    end if;
    
    if cuenta_PI(bit_in-1 downto bit_ampliado) >= -((2**bit_mem)-1) and cuenta_PI(bit_in-1 downto bit_ampliado) <= 0 then
      selector_PI <= STD_LOGIC_VECTOR(cuenta_PI(bit_ampliado+bit_mem-1 downto bit_ampliado));
    else 
      selector_PI <= (others => '0');
    end if;
  end process;
  
  Fin_col_PD <= '1' when cuenta_PD = 0 else '0'; 
  Fin_col_PI <= '1' when cuenta_PI = 0 else '0'; 
  sel_pisada_PD <= selector_PD;
  sel_pisada_PI <= selector_PI;
 

end Behavioral;