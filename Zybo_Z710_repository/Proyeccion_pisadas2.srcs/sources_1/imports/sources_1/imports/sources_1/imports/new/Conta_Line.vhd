library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Conta_Line is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           enable : in STD_LOGIC;
           filas : out unsigned(9 downto 0));     
end Conta_Line;

architecture Behavioral of Conta_Line is
    signal cuenta : unsigned(9 downto 0);

begin
    process(clk, rst)
    begin  
        if rst = '1' then
            cuenta <= (others => '0');
        elsif clk'event and clk = '1' then
            if enable = '1' then
                if cuenta = 525-1 then  
                    cuenta <= (others => '0');
                else
                    cuenta <= cuenta + 1;
                end if;
            end if;
        end if;
    end process;
   
    filas <= cuenta;  
     
end Behavioral;
