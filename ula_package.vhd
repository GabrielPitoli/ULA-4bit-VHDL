library IEEE;                                                                        -- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;                                                         -- habilita STD_LOGIC e STD_LOGIC_VECTOR

package ula_package is                                                               -- declaração do pacote

    component somador_completo is                                                    -- declaração do somador completo de 1 bit
        Port (                                                                       -- portas do somador completo
            a    : in  STD_LOGIC;                                                    -- bit de entrada A
            b    : in  STD_LOGIC;                                                    -- bit de entrada B
            cin  : in  STD_LOGIC;                                                    -- carry de entrada
            sum  : out STD_LOGIC;                                                    -- resultado da soma
            cout : out STD_LOGIC                                                     -- carry out
        );                                                                         
    end component;                                                                   -- fim da declaração do somador completo

    component somador_4bit is                                                        -- declaração do somador ripple carry de 4 bits
        Port (                                                                       
            a      : in  STD_LOGIC_VECTOR(3 downto 0);                               -- operando A de 4 bits
            b      : in  STD_LOGIC_VECTOR(3 downto 0);                               -- operando B de 4 bits
            cin    : in  STD_LOGIC;                                                  -- carry de entrada
            resultado : out STD_LOGIC_VECTOR(3 downto 0);                            -- resultado de 4 bits
            cout   : out STD_LOGIC;                                                  -- carry out final
            ovf    : out STD_LOGIC                                                   -- flag de overflow
        );                                                                          
    end component;                                                                   -- fim da declaração do somador de 4 bits

    component multiplicador_2x2 is                                                   -- declaração do multiplicador do 2x2
        Port (                                                                       
            a      : in  STD_LOGIC_VECTOR(1 downto 0);                               -- 2 bits de A
            b      : in  STD_LOGIC_VECTOR(1 downto 0);                               -- 2 bits de B
            resultado : out STD_LOGIC_VECTOR(3 downto 0)                             -- produto de 4 bits
        );                                                                           
    end component;                                                                   -- fim da declaração do multiplicador_2x2

    component comparador_4bit is                                                     -- declaração do comparador de 4 bits
        Port (                                                                       
            a   : in  STD_LOGIC_VECTOR(3 downto 0);                                  -- operando A de 4 bits
            b   : in  STD_LOGIC_VECTOR(3 downto 0);                                  -- operando B de 4 bits
            equ : out STD_LOGIC;                                                     -- '1' quando a = b
            grt : out STD_LOGIC;                                                     -- '1' quando a > b
            lst : out STD_LOGIC                                                      -- '1' quando a < b
        );                                                                           
    end component;                                                                   -- fim da declaração do comparador_4bit

end package ula_package;                                                             -- fim do pacote