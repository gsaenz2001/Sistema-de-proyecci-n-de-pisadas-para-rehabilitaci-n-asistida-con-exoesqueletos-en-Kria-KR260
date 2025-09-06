library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Sincro_VGA is
    Port ( clk : in STD_LOGIC;
           rst : in  STD_LOGIC;
           hsync : out STD_LOGIC;
           visible : out STD_LOGIC; 
           vsync : out STD_LOGIC; 
           filas : out unsigned(9 downto 0); 
           cols : out unsigned(9 downto 0));
end Sincro_VGA;

architecture Behavioral of Sincro_VGA is
    component Conta_Pxl is
        Port ( clk : in STD_LOGIC;
               rst : in STD_LOGIC;
               new_line : out STD_LOGIC;
               cols : out unsigned(9 downto 0));
    end component;
    
    component Conta_Line is
        Port ( clk : in STD_LOGIC;
               rst : in STD_LOGIC;
               enable : in STD_LOGIC;
               filas : out unsigned(9 downto 0));     
    end component;
    
    component Conta_Hsync is
        Port ( cols : in unsigned (9 downto 0);
               hsync : out STD_LOGIC;
               pxl_visible : out STD_LOGIC);
    end component;
    
    component Conta_Vsync is
        Port ( filas : in unsigned(9 downto 0);
               vsync : out STD_LOGIC;
               line_visible : out STD_LOGIC);
    end component;
    
    signal snew_line: STD_LOGIC;
    signal spxl_visible: STD_LOGIC;
    signal sline_visible: STD_LOGIC;
    signal shsync: STD_LOGIC;
    signal svsync: STD_LOGIC;
    signal scols: unsigned(9 downto 0);
    signal sfilas: unsigned(9 downto 0);
       
begin

    u0: Conta_Pxl port map( clk => clk,
                            rst => rst, 
                            new_line => snew_line,
                            cols => scols);
                                       
    u1: Conta_Line port map( clk => clk, 
                             rst => rst,
                             enable => snew_line,
                             filas => sfilas);
                             
    u2: Conta_Hsync port map( cols => scols,
                              hsync => shsync,
                              pxl_visible => spxl_visible);
                                  
    u3: Conta_Vsync port map( filas => sfilas,
                              vsync => svsync,
                              line_visible => sline_visible);
                                                                                    
    visible <= spxl_visible and sline_visible;
    hsync <= shsync;
    vsync <= svsync;
    cols <= scols;
    filas <= sfilas;
    
end Behavioral;
