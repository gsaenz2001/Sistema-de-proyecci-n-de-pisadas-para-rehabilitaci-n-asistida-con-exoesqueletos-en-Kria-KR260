library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity pinta_pantalla is
  Port (
    -- In ports
    visible      : in std_logic;
    col          : in unsigned(9 downto 0);
    fila         : in unsigned(9 downto 0);
    color        : in std_logic;
    --Posicion Columnas
    col_mov_PD   : in unsigned(9 downto 0);
    col_mov_PI   : in unsigned(9 downto 0);
    --Posicion Filas
    fila_mov_PD  : in unsigned (9 downto 0);
    fila_mov_PI  : in unsigned (9 downto 0);
    --Punto de referencia
    posicion_inicial : in std_logic_vector(9 downto 0); 
    --Memoria
    pintar_pisada_PD: in STD_LOGIC; 
    pintar_pisada_PI: in STD_LOGIC; 
    -- Out ports
    VDataRGB : out std_logic_vector(12-1 downto 0)
  );
end pinta_pantalla;

architecture Behavioral of pinta_pantalla is

    component comparador_fila is
        Port ( A : in unsigned(9 downto 0);
               B : in unsigned(9 downto 0);
               Z : out STD_LOGIC);
    end component;
    
    component comparador_col is
        Port ( A : in unsigned(9 downto 0);
               B : in unsigned(9 downto 0);
               Z : out STD_LOGIC);
    end component;
    
    component Puerta_And is
        Port ( A : in STD_LOGIC;
               B : in STD_LOGIC;
               Z : out STD_LOGIC);
    end component;
    
    component Mux4a1 is
      Port ( fondo,color_PD,color_PI : in std_logic_vector(11 downto 0);
             Sel : in STD_LOGIC_VECTOR (1 downto 0);
             Z : out STD_LOGIC_VECTOR (11 downto 0));
    end component;
    
    signal igual_col_PI : std_logic;
    signal igual_fila_PI : std_logic;
    signal igual_col_PD : std_logic;
    signal igual_fila_PD : std_logic;
    signal and_PI : std_logic;
    signal and_PD : std_logic;
    signal sel : std_logic_vector(1 downto 0);
     
    signal addr_r_pisada: integer;
    
    signal rojo_fondo : std_logic_vector(4-1 downto 0);
    signal verde_fondo : std_logic_vector(4-1 downto 0);
    signal azul_fondo : std_logic_vector(4-1 downto 0);
    signal VData_fondo : std_logic_vector(12-1 downto 0);
    
    signal rojo_PieD : std_logic_vector(4-1 downto 0);
    signal verde_PieD : std_logic_vector(4-1 downto 0);
    signal azul_PieD : std_logic_vector(4-1 downto 0);
    signal VData_PieD : std_logic_vector(12-1 downto 0);
    
    signal rojo_PieI : std_logic_vector(4-1 downto 0);
    signal verde_PieI : std_logic_vector(4-1 downto 0);
    signal azul_PieI : std_logic_vector(4-1 downto 0);
    signal VData_PieI : std_logic_vector(12-1 downto 0);
    signal col_roja : std_logic;
    
    signal VRGB_s : std_logic_vector(12-1 downto 0);
    
begin
   col_roja <= '1' when col = unsigned(posicion_inicial) else '0';
  -- PINTO CUADRÍCULA
  P_pinta: Process (visible, col, fila,color)
  begin  
  if visible = '1' then
    if color = '0' then
        -- Fondo blanco
        rojo_fondo   <= (others => '1');
        verde_fondo  <= (others => '1');
        azul_fondo   <= (others => '1');
        if col_roja = '1' then
            rojo_fondo   <= (others => '1');
            verde_fondo  <= (others => '0');
            azul_fondo   <= (others => '0');
        end if;
    else
        -- Fondo negro
        rojo_fondo   <= (others => '0');
        verde_fondo  <= (others => '0');
        azul_fondo   <= (others => '0');
        if col_roja = '1' then
            rojo_fondo   <= (others => '1');
            verde_fondo  <= (others => '0');
            azul_fondo   <= (others => '0');
        end if;
    end if; 
    VData_fondo <= rojo_fondo & verde_fondo & azul_fondo;
    
    -- Pintar pie derecho
    if color = '0' then
        if pintar_pisada_PD = '0' then     
            rojo_PieD   <= (others => '1');
            verde_PieD  <= (others => '1');
            azul_PieD   <= (others => '1'); 
        else
            rojo_PieD   <= (others => '0');
            verde_PieD  <= (others => '0');
            azul_PieD   <= (others => '0');
        end if;
    else
        if pintar_pisada_PD = '0' then     
            rojo_PieD   <= (others => '0');
            verde_PieD  <= (others => '0');
            azul_PieD   <= (others => '0'); 
        else
            rojo_PieD   <= (others => '1');
            verde_PieD  <= (others => '1');
            azul_PieD   <= (others => '1');
        end if;
    end if;
    VData_PieD <= rojo_PieD & verde_PieD & azul_PieD;
    
    -- Pintar pie izquierdo
    if color = '0' then
        if pintar_pisada_PI = '0' then     
            rojo_PieI   <= (others => '1');
            verde_PieI  <= (others => '1');
            azul_PieI   <= (others => '1'); 
        else
            rojo_PieI   <= (others => '0');
            verde_PieI  <= (others => '0');
            azul_PieI   <= (others => '0');
        end if;
    else
        if pintar_pisada_PI = '0' then     
            rojo_PieI   <= (others => '0');
            verde_PieI  <= (others => '0');
            azul_PieI   <= (others => '0'); 
        else
            rojo_PieI   <= (others => '1');
            verde_PieI  <= (others => '1');
            azul_PieI   <= (others => '1');
        end if;
    end if;
    VData_PieI <= rojo_PieI & verde_PieI & azul_PieI;
    
    VDataRGB <= VRGB_s;
    else
        VDataRGB <= (others => '0');
    end if;
  end process;
  
  
    u0: comparador_col port map( A => col_mov_PI,
                                 B => col,
                                 Z => igual_col_PI);
                             
    u1: comparador_fila port map( A => fila,
                                  B => fila_mov_PI,
                                  Z => igual_fila_PI);
                             
    u2: comparador_col port map( A => col_mov_PD,
                                 B => col,
                                 Z => igual_col_PD);
    
    u3: comparador_fila port map( A => fila,
                                  B => fila_mov_PD,
                                  Z => igual_fila_PD);

    u4: Puerta_And port map( A => igual_col_PI,
                             B => igual_fila_PI,
                             Z => and_PI);
    
    u5: Puerta_And port map( A => igual_col_PD,
                             B => igual_fila_PD,
                             Z => and_PD);

    sel <= and_PI & and_PD;  
    u6: Mux4a1 port map( fondo => VData_fondo,
                         color_PD => VData_PieD,
                         color_PI => VData_PieI,
                         Sel => sel, 
                         Z => VRGB_s);

end Behavioral;