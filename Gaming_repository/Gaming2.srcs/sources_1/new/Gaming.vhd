library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Gaming is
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
end Gaming;

architecture Behavioral of Gaming is

    component Clock_PLL is  
            generic ( CLKIN_PERIOD : real := 8.000; -- input clock period (8ns)
                      CLK_MULTIPLY : integer := 8; -- multiplier
                      CLK_DIVIDE : integer := 1; -- divider
                      CLKOUT0_DIV : integer := 8; -- serial clock divider
                      CLKOUT1_DIV : integer := 40); -- pixel clock divider
            
            port( clk_i : in std_logic; -- input clock
                  clk0_o : out std_logic; -- serial clock 125MHz
                  clk1_o : out std_logic); -- pixel clock 25MHz   
    end component;
    
    component Sincro_VGA is
        Port ( clk : in std_logic;
               rst : in  std_logic;
               hsync : out std_logic;
               visible : out std_logic; 
               vsync : out std_logic; 
               filas : out unsigned(9 downto 0); 
               cols : out unsigned(9 downto 0));
    end component;
    
    component Parte_Final is
        generic ( Fila_bit : integer := 10;
                  Col_bit : integer := 10;
                  Fila_bit_memoria : integer := 4;  --log2_const(16) (16 son el nºfilas)
                  Col_bit_memoria : integer := 16;
                  Col_bit_memoria_log : integer := 4);
        Port ( clk : in STD_LOGIC;  
               rst : in STD_LOGIC;
               filas_VGA : in unsigned(9 downto 0); 
               cols_VGA : in unsigned(9 downto 0); 
               visible : in STD_LOGIC; 
               --DATOS ROS2
               sep_pisada : in std_logic_vector(9 downto 0); 
               sep_pie : in std_logic_vector(9 downto 0); 
               avance : in std_logic_vector(9 downto 0); 
               posicion_inicial : in std_logic_vector(9 downto 0);
               --botones salida    
               sel_color : in STD_LOGIC;
               VDataRGB : out std_logic_vector(12-1 downto 0));
    end component;
    
    signal s_clk0_o : std_logic;
    signal s_clk1_o : std_logic;
    
    signal s_filas : unsigned(10-1 downto 0);
    signal s_columnas : unsigned(10-1 downto 0);

    signal VActive : std_logic;
    
begin
    u0: Clock_PLL port map( clk_i => clk, 
                            clk0_o => s_clk0_o,
                            clk1_o => s_clk1_o);
    
    u1: Sincro_VGA port map( clk => s_clk1_o,
                             rst => rst,    
                             hsync => hsync_out,
                             visible => VActive,                         
                             vsync => vsync_out,
                             filas => s_filas,
                             cols => s_columnas);

    u3: Parte_Final port map(clk => s_clk0_o,
                             rst => rst,
                             filas_VGA => s_filas,
                             cols_VGA => s_columnas, 
                             visible => VActive,  
                             sep_pisada => sep_pisada(9 downto 0),
                             sep_pie => sep_pie(9 downto 0),
                             avance => avance(9 downto 0),
                             posicion_inicial => posicion_inicial(9 downto 0),
                             sel_color => sel_color, 
                             VDataRGB => vga_color);
end Behavioral;
