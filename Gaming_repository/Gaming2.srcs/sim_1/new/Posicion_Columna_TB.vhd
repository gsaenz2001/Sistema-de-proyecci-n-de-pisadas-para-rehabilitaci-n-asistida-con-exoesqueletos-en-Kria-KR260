library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity Posicion_Columna_TB is
--  Port ( );
end Posicion_Columna_TB;

architecture Behavioral of Posicion_Columna_TB is
    component Posicion_Columna is
        generic (Col_bit_in : integer);
        Port (rst : in STD_LOGIC;
              clk : in STD_LOGIC;
              distancia_pisada : in std_logic_vector(Col_bit_in-1 downto 0);
              avance : in std_logic_vector(Col_bit_in-1 downto 0);
              columna_PD : out unsigned(Col_bit_in-1 downto 0);
              columna_PI : out unsigned(Col_bit_in-1 downto 0));
    end component;
    
    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '0';
    signal distancia_pisada : STD_LOGIC_VECTOR(10-1 downto 0) := (others => '0'); 
    signal avance : STD_LOGIC_VECTOR(10-1 downto 0) := (others => '0');
    signal columna_PD : unsigned(10-1 downto 0):= to_unsigned(150, 10);
    signal columna_PI : unsigned(10-1 downto 0):= to_unsigned(150, 10); 
    constant clk_period_125 : time := 5 ns;
    signal counter : unsigned(12 downto 0) := (others => '0');

begin
    clk <= not clk after clk_period_125/2;  
    rst <= '1','0' after 200ns;
    distancia_pisada <= STD_LOGIC_VECTOR(TO_UNSIGNED(90, 10));
        process(clk)
    begin
        if rising_edge(clk) then
            if counter = 5000 then
                counter <= (others => '0');
                avance <= STD_LOGIC_VECTOR(unsigned(avance) + 1);
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
    u0: Posicion_Columna generic map (Col_bit_in => 10)
                         port map (clk => clk,
                                   rst => rst,
                                   distancia_pisada => distancia_pisada,
                                   avance => avance,
                                   columna_PD => columna_PD,
                                   columna_PI => columna_PI);

end Behavioral;
