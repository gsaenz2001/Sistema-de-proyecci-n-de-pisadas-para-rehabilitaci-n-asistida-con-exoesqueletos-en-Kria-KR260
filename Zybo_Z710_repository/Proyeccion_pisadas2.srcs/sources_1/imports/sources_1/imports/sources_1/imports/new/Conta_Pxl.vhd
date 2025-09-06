library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Definicion del componente
entity Conta_Pxl is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           new_line : out STD_LOGIC;
           cols : out unsigned(9 downto 0));
end Conta_Pxl;

architecture Behavioral of Conta_Pxl is
-- Señales intermedias y constantes
    signal cuenta : unsigned(9 downto 0);

begin
-- Declaracion del process de funcionamiento
    process(clk, rst)
    begin  
        if rst = '1' then
            cuenta <= (others => '0');
        elsif clk'event and clk = '1' then
            if cuenta = 800-1 then   -- Nº columnas
                cuenta <= (others => '0');
            else
                cuenta <= cuenta + 1;
            end if;
        end if;
    end process;

-- Señales de salida del componente   
    new_line <= '1' when cuenta = 800-1 else '0';
    cols <= cuenta;
    
end Behavioral;
