library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity Timer_avance is
  generic ( Max_cuenta: integer);
  Port (clk    : in STD_LOGIC;  
        rst    : in STD_LOGIC;
        en_avance : out STD_LOGIC);
end Timer_avance;

architecture Behavioral of Timer_avance is
    signal tiempo   : STD_LOGIC := '0'; 
    signal cuenta   : integer range 0 to Max_cuenta-1 := 0;
begin
process(clk, rst)
    begin  
        if rst = '1' then
            tiempo   <= '0';
            cuenta   <= 0;
        elsif rising_edge(clk) then
            if cuenta = Max_cuenta-1 then
                tiempo   <= not tiempo;
                cuenta   <= 0;
                if tiempo = '0' then 
                    en_avance <= '1';    
                end if;
            else 
                cuenta <= cuenta + 1;
                en_avance <= '0'; 
            end if;
        end if;
    end process;    

end Behavioral;
