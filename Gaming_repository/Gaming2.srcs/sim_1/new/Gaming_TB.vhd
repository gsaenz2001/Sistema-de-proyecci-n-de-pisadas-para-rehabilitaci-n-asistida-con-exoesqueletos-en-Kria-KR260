library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Gaming_TB is
--  Port ( );
end Gaming_TB;

architecture Behavioral of Gaming_TB is
    component Gaming is
        Port ( clk : in STD_LOGIC;  
               rst : in STD_LOGIC;
               --VGA
               hsync_out : out std_logic;
               vsync_out : out std_logic;
               vga_color : out std_logic_vector(11 downto 0); 
               --DATOS ROS2
               sep_pisada : in std_logic_vector(31 downto 0); 
               sep_pie : in std_logic_vector(31 downto 0); 
               avance : in std_logic_vector(31 downto 0); 
               posicion_inicial : in std_logic_vector(31 downto 0); 
               --botones salida    
               sel_color : in STD_LOGIC);
    end component;
    
    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '0';
    signal hsync_out : STD_LOGIC;
    signal vsync_out : STD_LOGIC;
    signal vga_color : STD_LOGIC_VECTOR(11 downto 0);
    signal sep_pisada : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal sep_pie : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal avance : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal sel_color : STD_LOGIC := '0';
    signal posicion_inicial : std_logic_vector(31 downto 0) := std_logic_vector(to_unsigned(150, 32));
    
    constant clk_period_125 : time := 5 ns;
    signal counter : unsigned(12 downto 0) := (others => '0'); -- Para contar hasta 4239. Equivale a 21.1975us

begin
    clk <= not clk after clk_period_125/2;  
    rst <= '1','0' after 500ns;
    sep_pisada <= STD_LOGIC_VECTOR(TO_UNSIGNED(90, 32));
    sep_pie <= STD_LOGIC_VECTOR(TO_UNSIGNED(0, 32));
    process(clk)
    begin
        if rising_edge(clk) then
            if counter = 100 then
                counter <= (others => '0');
                avance <= STD_LOGIC_VECTOR(unsigned(avance) + 1);
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

    u0: Gaming port map (clk => clk,
                         rst => rst,
                         hsync_out => hsync_out,
                         vsync_out => vsync_out,
                         vga_color => vga_color,
                         sep_pisada => sep_pisada,
                         sep_pie => sep_pie,
                         avance => avance,
                         posicion_inicial => posicion_inicial,
                         sel_color => sel_color);

end Behavioral;