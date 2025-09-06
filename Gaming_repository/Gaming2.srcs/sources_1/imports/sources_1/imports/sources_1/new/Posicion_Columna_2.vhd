library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Posicion_Columna is
    generic (Col_bit_in : integer);
    Port (rst : in STD_LOGIC;
          clk : in STD_LOGIC;
          distancia_pisada : in std_logic_vector(Col_bit_in-1 downto 0);
          avance : in std_logic_vector(Col_bit_in-1 downto 0);
          en_avance : in STD_LOGIC;
          posicion_inicial : in std_logic_vector(Col_bit_in-1 downto 0);
          columna_PD : out unsigned(Col_bit_in-1 downto 0);
          columna_PI : out unsigned(Col_bit_in-1 downto 0));
end Posicion_Columna;

architecture Behavioral of Posicion_Columna is

    signal movimiento_PI : unsigned(Col_bit_in-1 downto 0); 
    signal movimiento_PD : unsigned(Col_bit_in-1 downto 0); 
     
    signal avance_actual : unsigned(Col_bit_in-1 downto 0) := (others => '0');
    --signal avance_anterior : unsigned(Col_bit_in-1 downto 0) := (others => '0'); 
    
    signal limite_PI: std_logic := '0';
    signal limite_PD: std_logic := '0';
    
    signal s_posicion_inicial : unsigned(Col_bit_in-1 downto 0);
    signal distancia_pisada_int : unsigned(Col_bit_in-1 downto 0);  -- Variable para convertir distancia_pisada
    signal distancia_pisada_last : unsigned(Col_bit_in-1 downto 0);  -- Variable para convertir distancia_pisada
begin

    process(clk, rst)
    begin
    
        if rst = '1' then
            s_posicion_inicial <= unsigned(posicion_inicial);
            distancia_pisada_int <= (unsigned(distancia_pisada));
            movimiento_PI <= s_posicion_inicial;
            movimiento_PD <= s_posicion_inicial + (distancia_pisada_int + 64); 
            avance_actual <= unsigned(avance);

            distancia_pisada_last <= distancia_pisada_int;
        elsif rising_edge(clk) then 
            if en_avance = '1' then
                avance_actual <= unsigned(avance);
                s_posicion_inicial <= unsigned(posicion_inicial);
            else 
                avance_actual <= (others => '0');
            end if;       
            distancia_pisada_int <= (unsigned(distancia_pisada));
            
            if distancia_pisada_last /= distancia_pisada_int then
                distancia_pisada_last <= distancia_pisada_int;
                movimiento_PI <= s_posicion_inicial;
                movimiento_PD <= s_posicion_inicial + (distancia_pisada_int + 64); 
            else
                if limite_PI = '1' then
                    movimiento_PI <= "0010000000" + movimiento_PI + (distancia_pisada_int(Col_bit_in-2 downto 0) & '0');
                else
                    movimiento_PI <= movimiento_PI - avance_actual;
                end if; 
                
                if limite_PD = '1' then
                    movimiento_PD <= 128 + movimiento_PD + (distancia_pisada_int(Col_bit_in-2 downto 0) & '0');
                else
                    movimiento_PD <= movimiento_PD - avance_actual;
                end if;   
            end if;   
      end if;
    end process;
    
    limite_PI <= '1' when movimiento_PI <= s_posicion_inicial else '0';
    limite_PD <= '1' when movimiento_PD <= s_posicion_inicial else '0';  
    
    columna_PI <= movimiento_PI; 
    columna_PD <= movimiento_PD;
end Behavioral;
