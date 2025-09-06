library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Proyeccion_Final_TB is
--  Port ( );
end Proyeccion_Final_TB;

architecture Behavioral of Proyeccion_Final_TB is
    component Proyeccion_Final is
        Port ( clk : in STD_LOGIC;  
               rst : in STD_LOGIC;
               --VGA
               hsync_out : out std_logic;
               vsync_out : out std_logic;
               vga_color : out std_logic_vector(11 downto 0); 
               --botones salida   
               C1 : in STD_LOGIC;           
               C2 : in STD_LOGIC; 
               F1 : in STD_LOGIC;          
               F2 : in STD_LOGIC;    
               sel_color : in STD_LOGIC);
    end component;
    
    signal clk : STD_LOGIC := '0';
    signal rst : STD_LOGIC := '0';
    signal hsync_out : STD_LOGIC;
    signal vsync_out : STD_LOGIC;
    signal vga_color : STD_LOGIC_VECTOR(11 downto 0);
    signal C1 : STD_LOGIC := '1';
    signal C2 : STD_LOGIC := '0';
    signal F1 : STD_LOGIC := '0';
    signal F2 : STD_LOGIC := '0';
    signal sel_color : STD_LOGIC := '0';
    
    constant clk_period_125 : time := 5 ns;    
begin
    clk <= not clk after clk_period_125/2;  
    rst <= '1','0' after 500ns;
    --C1 <= '1';
    --C2 <= '0';
    u0: Proyeccion_Final port map (clk => clk,
                                   rst => rst,
                                   hsync_out => hsync_out,
                                   vsync_out => vsync_out,
                                   vga_color => vga_color,
                                   C1 => C1,
                                   C2 => C2,
                                   F1 => F1,
                                   F2 => F2,
                                   sel_color => sel_color);
end Behavioral;
