library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  

entity Datos_ROS is
    generic ( Max_cuenta: integer);
    Port ( clk    : in STD_LOGIC;  
           rst    : in STD_LOGIC;
           C1 : in STD_LOGIC;
           C2 : in STD_LOGIC;
           F1 : in STD_LOGIC;
           F2 : in STD_LOGIC;
           avance : out std_logic_vector(9 downto 0);
           sep_pisada : out std_logic_vector(9 downto 0); 
           sep_pie : out std_logic_vector(9 downto 0)); 
end Datos_ROS;

architecture Behavioral of Datos_ROS is
    signal s_sep_pie : unsigned(9 downto 0) := (others => '0');
    signal s_sep_pisada : unsigned(9 downto 0) := (others => '0');
    
    signal c_stado : std_logic_vector(1 downto 0);
    signal f_stado : std_logic_vector(1 downto 0);
    
    signal tiempo   : STD_LOGIC := '0'; 
    signal cuenta   : integer range 0 to Max_cuenta-1 := 0;
    signal s_avance : unsigned(9 downto 0) := (others => '0'); -- Interno para avance

begin
    c_stado <= C1 & C2;
    f_stado <= F1 & F2;  
    process (C1, C2, F1, F2, c_stado, f_stado)
    begin
        -- SEPARACION ENTRE PISADAS
        case c_stado  is
            when "00"  => s_sep_pisada <= to_unsigned(0, 10);
            when "01"  => s_sep_pisada <= to_unsigned(50, 10);
            when "10"  => s_sep_pisada <= to_unsigned(90, 10);
            when "11"  => s_sep_pisada <= to_unsigned(100, 10);
            when others => s_sep_pisada <= to_unsigned(0, 10);
        end case;
        
        -- SEPARACION ENTRE PIES
        case f_stado is
            when "00"  => s_sep_pie <= to_unsigned(0, 10);
            when "01"  => s_sep_pie <= to_unsigned(100, 10);
            when "10"  => s_sep_pie <= to_unsigned(200, 10);
            when "11"  => s_sep_pie <= to_unsigned(352, 10);
            when others => s_sep_pie <= to_unsigned(0, 10);
        end case;
    end process;
    
    process(clk, rst)
    begin  
        if rst = '1' then
            tiempo   <= '0';
            cuenta   <= 0;
            s_avance <= (others => '0'); 
        elsif rising_edge(clk) then
            if cuenta = Max_cuenta-1 then
                tiempo   <= not tiempo;
                cuenta   <= 0;
                if tiempo = '0' then -- Aumentar avance solo en flanco de bajada de tiempo
                    --s_avance <= s_avance + 1;
                    s_avance <= to_unsigned(1, 10);
                end if;
            else 
                cuenta <= cuenta + 1;
                s_avance <= to_unsigned(0, 10);
            end if;
        end if;
    end process;    
    
    avance <= std_logic_vector(s_avance); 
    sep_pie <= std_logic_vector(s_sep_pie);
    sep_pisada <= std_logic_vector(s_sep_pisada);

end Behavioral;
