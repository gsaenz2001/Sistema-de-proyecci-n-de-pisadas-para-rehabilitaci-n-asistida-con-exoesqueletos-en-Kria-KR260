library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Puerta_And is
    Port ( A : in STD_LOGIC;
           B : in STD_LOGIC;
           Z : out STD_LOGIC);
end Puerta_And;

architecture Behavioral of Puerta_And is

begin

    Z <= A and B;

end Behavioral;
