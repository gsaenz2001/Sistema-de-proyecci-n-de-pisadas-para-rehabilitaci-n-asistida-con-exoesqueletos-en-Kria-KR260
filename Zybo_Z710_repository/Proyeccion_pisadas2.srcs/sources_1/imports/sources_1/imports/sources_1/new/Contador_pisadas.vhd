library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Contador_pisadas is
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
end Contador_pisadas;

architecture Behavioral of Contador_pisadas is
    signal cuenta_cols_PI: unsigned(Col_bit_in downto 0) := (others => '0'); --USO 1 BIT MAS PARA EL CASO DE QUE DESBORDE
    signal cuenta_cols_PD: unsigned(Col_bit_in downto 0) := (others => '0'); --VALOR MAXIMO 2047. VALOR MAXIMO POSIBLE DE POSICION 768, VALOR MAXIMO DE SEP_PISADA 2^10-1 = 1024

--NECESARIAS PARA EL INICIO DESPUES DE QUE SE DESACTIVE EL RST
    signal columna_pos_last_PI: unsigned(Col_bit_in-1 downto 0) := (others => '0'); 
    signal columna_pos_last_PD: unsigned(Col_bit_in-1 downto 0) := (others => '0'); 
begin

    process(clk)
    begin  
        if rising_edge(clk) then
            if rst = '1' then
                cuenta_cols_PI <= '0' & columna_pos_PI;
                cuenta_cols_PD <= '0' & columna_pos_PD;
                columna_pos_last_PI <= columna_pos_PI;
            else
                if columna_pos_PI /= columna_pos_last_PI then
                    cuenta_cols_PI <= '0' & columna_pos_PI;
                    columna_pos_last_PI <= columna_pos_PI;
                elsif cuenta_cols_PI > 768 then
                    cuenta_cols_PI <= '0' & columna_pos_PI;
                elsif en_cuenta_PI = '1' then
                    cuenta_cols_PI <= 128 + cuenta_cols_PI + to_unsigned(2 * to_integer(unsigned(sep_pisada)), Col_bit_in+1);
                end if;
    
                if columna_pos_PD /= columna_pos_last_PD then
                    cuenta_cols_PD <= '0' & columna_pos_PD;
                    columna_pos_last_PD <= columna_pos_PD;
                elsif cuenta_cols_PD > 768 then
                    cuenta_cols_PD <= '0' & columna_pos_PD;
                elsif en_cuenta_PD = '1' then
                    cuenta_cols_PD <= 128 + cuenta_cols_PD + to_unsigned(2 * to_integer(unsigned(sep_pisada)), Col_bit_in+1);
                end if;
            end if;
        end if;
    end process;
    
    columna_contador_PI <= cuenta_cols_PI(Col_bit_in-1 downto 0);
    columna_contador_PD <= cuenta_cols_PD(Col_bit_in-1 downto 0);

end Behavioral;
