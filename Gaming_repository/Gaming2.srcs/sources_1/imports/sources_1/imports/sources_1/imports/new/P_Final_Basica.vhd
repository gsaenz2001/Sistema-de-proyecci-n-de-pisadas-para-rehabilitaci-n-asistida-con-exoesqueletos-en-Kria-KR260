library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Parte_Final is
    generic ( Fila_bit : integer := 10;
              Col_bit : integer := 10;
              Fila_bit_memoria : integer := 4;  --log2_const(16) (16 son el nºfilas)
              Col_bit_memoria : integer := 16;
              Col_bit_memoria_log : integer := 4);
    Port ( clk : in STD_LOGIC;  
           rst : in STD_LOGIC;  
           --DATOS SYNC VGA
           filas_VGA : in unsigned(9 downto 0); 
           cols_VGA : in unsigned(9 downto 0);
           visible : in STD_LOGIC;
           --DATOS ROS2
           sep_pisada : in std_logic_vector(9 downto 0); 
           sep_pie : in std_logic_vector(9 downto 0); 
           avance : in std_logic_vector(9 downto 0); 
           posicion_inicial : in std_logic_vector(9 downto 0); 
           --botones     
           sel_color : in STD_LOGIC;
           --DATOS HDMI
           VDataRGB : out std_logic_vector(12-1 downto 0));
end Parte_Final;

 architecture Behavioral of Parte_Final is
    
    component pinta_pantalla is
      Port (
        -- In ports
        visible      : in std_logic;
        col          : in unsigned(9 downto 0);
        fila         : in unsigned(9 downto 0);
        color        : in std_logic;
        --Posicion Columnas
        col_mov_PD     : in unsigned(10-1 downto 0);
        col_mov_PI     : in unsigned(10-1 downto 0);
        --Posicion Filas
        fila_mov_PD     : in unsigned (10-1 downto 0);
        fila_mov_PI     : in unsigned (10-1 downto 0);
       --Punto de referencia
        posicion_inicial : in std_logic_vector(9 downto 0); 
        --Memoria
        pintar_pisada_PD: in STD_LOGIC; 
        pintar_pisada_PI: in STD_LOGIC; 
        -- Out ports
        VDataRGB : out std_logic_vector(12-1 downto 0));
    end component;
    
    component Timer_avance is
      generic ( Max_cuenta: integer);
      Port (clk    : in STD_LOGIC;  
            rst    : in STD_LOGIC;
            en_avance : out STD_LOGIC);
    end component;
    
    component Posicion_Columna is
       generic ( Col_bit_in : integer); 
       Port (  clk : in STD_LOGIC;  
               rst : in STD_LOGIC;
               distancia_pisada : in std_logic_vector(Col_bit_in-1 downto 0); 
               avance : in std_logic_vector(Col_bit_in-1 downto 0);
               en_avance : in STD_LOGIC;
               posicion_inicial : in std_logic_vector(Col_bit_in-1 downto 0);
               columna_PD : out unsigned(Col_bit_in-1 downto 0);
               columna_PI : out unsigned(Col_bit_in-1 downto 0));
    end component;
    
    component Posicion_Fila is
       generic (Fila_bit_in : integer);
       Port ( --la unica entrada serán la fila que recibiré de los sensores
              distancia_pie : in std_logic_vector(Fila_bit_in-1 downto 0);
              fila_PD : out unsigned (Fila_bit_in-1 downto 0);
              fila_PI : out unsigned (Fila_bit_in-1 downto 0));
    end component;
    
    component Memoria is
      generic (Col_bit_mem : integer;
               Fila_bit_mem : integer);
      port ( clk  : in  std_logic;  
             addr_pisada : in  std_logic_vector(Fila_bit_mem-1 downto 0);
             dout_pisada : out std_logic_vector(Col_bit_mem-1 downto 0));
    end component;
    
    component Mux16 is
        generic (Col_bit_mem : integer;
                 Fila_bit_mem : integer);
        Port ( Sel : in STD_LOGIC_VECTOR(3 downto 0);
               A : in STD_LOGIC_VECTOR (15 downto 0);
               Z : out STD_LOGIC);
    end component;
    
    component Calculo_address is
      generic (bit_in : integer;
               bit_mem : integer;
               bit_ampliado : integer); --2 bits
      Port ( clk : in STD_LOGIC;  
             rst : in STD_LOGIC;
             fila         : in unsigned(bit_in-1 downto 0);
             fila_mov_PD  : in unsigned (bit_in-1 downto 0);
             fila_mov_PI  : in unsigned (bit_in-1 downto 0);
             address_pisada_PI : out STD_LOGIC_VECTOR(bit_mem-1 downto 0);
             address_pisada_PD : out STD_LOGIC_VECTOR(bit_mem-1 downto 0));
    end component;
    
    component Calculo_Sel is
      generic (bit_in : integer;
           bit_mem : integer;
           bit_ampliado : integer);
      Port ( col         : in unsigned(bit_in-1 downto 0);
             col_mov_PD  : in unsigned (bit_in-1 downto 0);
             col_mov_PI  : in unsigned (bit_in-1 downto 0);
             sel_pisada_PD : out STD_LOGIC_VECTOR(bit_mem-1 downto 0);
             sel_pisada_PI : out STD_LOGIC_VECTOR(bit_mem-1 downto 0);
             Fin_col_PD : out STD_LOGIC;
             Fin_col_PI : out STD_LOGIC);
    end component;
    
    component Contador_pisadas is
       generic ( Col_bit_in : integer);
       Port ( clk : in STD_LOGIC;    
              rst : in STD_LOGIC;
              sep_pisada : in std_logic_vector(Col_bit_in-1 downto 0);
              en_cuenta_PI : in STD_LOGIC;
              en_cuenta_PD : in STD_LOGIC;
              columna_pos_PI : in unsigned(Col_bit_in-1 downto 0);
              columna_pos_PD : in unsigned(Col_bit_in-1 downto 0);
              columna_contador_PI : out unsigned(Col_bit_in-1 downto 0);
              columna_contador_PD : out unsigned(Col_bit_in-1 downto 0));
    end component;
    
    component Minima_pisada is
        generic ( Col_bit_in : integer); 
        Port (columna_pos_PI : in unsigned(Col_bit_in-1 downto 0);
              columna_pos_PD : in unsigned(Col_bit_in-1 downto 0);
              sep_pisada : in std_logic_vector(Col_bit_in-1 downto 0);
              resultado_PI : out unsigned(Col_bit_in-1 downto 0);
              resultado_PD : out unsigned(Col_bit_in-1 downto 0));
    end component;
  
    ------PIE IZQUIERDO---
    signal scolumna_PI: unsigned (Col_bit-1 downto 0);
    signal scolumna_PI_2: unsigned (Col_bit-1 downto 0);
    signal scolumna_PI_3: unsigned (Col_bit-1 downto 0);
    signal sfila_PI: unsigned (Fila_bit-1 downto 0);
    signal Fin_pisada_PI : STD_LOGIC;
    signal address_pisada_PI : std_logic_vector(Fila_bit_memoria-1 downto 0);
    signal not_address_pisada_PI : std_logic_vector(Fila_bit_memoria-1 downto 0);
    
    ------PIE DERECHO---
    signal scolumna_PD: unsigned (Col_bit-1 downto 0);
    signal scolumna_PD_2: unsigned (Col_bit-1 downto 0);
    signal scolumna_PD_3: unsigned (Col_bit-1 downto 0);
    signal sfila_PD: unsigned (Fila_bit-1 downto 0);
    signal Fin_pisada_PD : STD_LOGIC;
    signal address_pisada_PD : std_logic_vector(Fila_bit_memoria-1 downto 0);

    ------MEMORIA-------
    signal s_dataout_pisada_PD : std_logic_vector(Col_bit_memoria-1 downto 0);
    signal s_dataout_pisada_PI : std_logic_vector(Col_bit_memoria-1 downto 0);
    
    signal select_pisada_PD : std_logic_vector(Fila_bit_memoria-1 downto 0);
    signal select_pisada_PI : std_logic_vector(Fila_bit_memoria-1 downto 0);
    signal bit_pisada_PD : STD_LOGIC;
    signal bit_pisada_PI : STD_LOGIC;
    
    signal signal_en_avance : STD_LOGIC;
      
begin

    u0: pinta_pantalla port map( visible => visible,
                                 col => cols_VGA,
                                 fila => filas_VGA, 
                                 color => sel_color,
                                 col_mov_PD => scolumna_PD_3,
                                 col_mov_PI => scolumna_PI_3, 
                                 fila_mov_PD => sfila_PD, 
                                 fila_mov_PI => sfila_PI,
                                 posicion_inicial => posicion_inicial,  
                                 pintar_pisada_PD => bit_pisada_PD,
                                 pintar_pisada_PI => bit_pisada_PI,
                                 VDataRGB => VDataRGB); 
                               
    u0_1:Timer_avance generic map(Max_cuenta => 10000)     --12500000 en simulacion
                        port map(clk => clk,
                                 rst => rst,
                                 en_avance => signal_en_avance);
                                 
    u1:Posicion_Columna generic map(Col_bit_in => Col_bit)
                        port map(clk => clk,
                                 rst => rst,
                                 distancia_pisada => sep_pisada, 
                                 avance => avance,
                                 posicion_inicial => posicion_inicial, 
                                 en_avance => signal_en_avance,
                                 columna_PD => scolumna_PD,
                                 columna_PI => scolumna_PI);                           
                              
    u2: Posicion_Fila generic map(Fila_bit_in => Fila_bit)  
                      port map(distancia_pie => sep_pie, 
                               fila_PD => sfila_PD,
                               fila_PI => sfila_PI);
                               
    u3: Calculo_address generic map(bit_in => Fila_bit,
                                    bit_mem => Fila_bit_memoria,
                                    bit_ampliado => 2)  
                            port map(clk => clk,
                                     rst => rst,
                                     fila => filas_VGA,        
                                     fila_mov_PD => sfila_PD,
                                     fila_mov_PI => sfila_PI, 
                                     address_pisada_PI => address_pisada_PI,
                                     address_pisada_PD => address_pisada_PD);
    
    u4: Memoria generic map(Col_bit_mem => Col_bit_memoria,
                            Fila_bit_mem => Fila_bit_memoria) 
                port map(clk => clk,
                         addr_pisada => address_pisada_PD, 
                         dout_pisada => s_dataout_pisada_PD);
                      
    not_address_pisada_PI <= not(address_pisada_PI);
    u4_2: Memoria generic map(Col_bit_mem => Col_bit_memoria,
                              Fila_bit_mem => Fila_bit_memoria) 
                  port map(clk => clk,
                           addr_pisada => not_address_pisada_PI, 
                           dout_pisada => s_dataout_pisada_PI);
    
    u5: Mux16 generic map(Col_bit_mem => Col_bit_memoria,
                          Fila_bit_mem => Fila_bit_memoria)
              port map(Sel => select_pisada_PD,
                       A => s_dataout_pisada_PD, 
                       Z => bit_pisada_PD);
                       
    u5_2: Mux16 generic map(Col_bit_mem => Col_bit_memoria,
                            Fila_bit_mem => Fila_bit_memoria)
                port map(Sel => select_pisada_PI,
                         A => s_dataout_pisada_PI, 
                         Z => bit_pisada_PI);
                        
    u6: Calculo_Sel generic map(bit_in => Col_bit,
                                 bit_mem => Col_bit_memoria_log,
                                 bit_ampliado => 3)
                     port map(col => cols_VGA,        
                              col_mov_PD => scolumna_PD_3,
                              col_mov_PI => scolumna_PI_3, 
                              sel_pisada_PD => select_pisada_PD,
                              sel_pisada_PI => select_pisada_PI,
                              Fin_col_PD => Fin_pisada_PD,
                              Fin_col_PI => Fin_pisada_PI);                                        
                                             
    u7: Minima_pisada generic map(Col_bit_in => Col_bit)
                       port map(columna_pos_PI => scolumna_PI,
                                columna_pos_PD => scolumna_PD,
                                sep_pisada => sep_pisada,
                                resultado_PI => scolumna_PI_2,
                                resultado_PD => scolumna_PD_2);     
                                
    u8: Contador_pisadas generic map(Col_bit_in => Col_bit)
                          port map( clk => clk,
                                    rst => rst, 
                                    sep_pisada => sep_pisada,
                                    en_cuenta_PI => Fin_pisada_PI,
                                    en_cuenta_PD => Fin_pisada_PD,
                                    columna_pos_PI => scolumna_PI_2,
                                    columna_pos_PD => scolumna_PD_2,
                                    columna_contador_PI => scolumna_PI_3,
                                    columna_contador_PD => scolumna_PD_3);
                                                                                                                                                                                                                                                              
end Behavioral;               
                              
                              
