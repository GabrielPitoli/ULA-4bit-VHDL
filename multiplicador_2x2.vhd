library IEEE;                                                                       -- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;                                                        -- habilita STD_LOGIC e STD_LOGIC_VECTOR

entity multiplicador_2x2 is                                                         -- declaração da entidade do multiplicador 2x2 bits
    Port (                                                                         
        a      : in  STD_LOGIC_VECTOR(1 downto 0);                                  -- entrada: 2 bits de A
        b      : in  STD_LOGIC_VECTOR(1 downto 0);                                  -- entrada: 2 bits de B
        resultado : out STD_LOGIC_VECTOR(3 downto 0)                                -- saída: produto de 4 bits
    );                                                                             
end multiplicador_2x2;                                                              -- fim da entidade

architecture arq_mul of multiplicador_2x2 is                                        -- arquitetura comportamental do multiplicador

    signal pp0       : STD_LOGIC_VECTOR(1 downto 0);                                -- produto parcial 0: b × a(0)
    signal pp1       : STD_LOGIC_VECTOR(1 downto 0);                                -- produto parcial 1: b × a(1)
    signal carry_p : STD_LOGIC;                                                     -- carry gerado na soma dos produtos parciais nos bits 1 e 2

begin                                                                               -- início da descrição comportamental

    -- produto parcial 0: multiplica b pelo bit 0 de a (AND bit a bit)
    pp0(0) <= b(0) AND a(0);                                                        -- bit 0 do produto parcial 0
    pp0(1) <= b(1) AND a(0);                                                        -- bit 1 do produto parcial 0

    -- produto parcial 1: multiplica b pelo bit 1 de a (AND bit a bit)
    pp1(0) <= b(0) AND a(1);                                                        -- bit 0 do produto parcial 1
    pp1(1) <= b(1) AND a(1);                                                        -- bit 1 do produto parcial 1

    resultado(0) <= pp0(0);                                                         -- bit 0 do resultado

    resultado(1)  <= pp0(1) XOR pp1(0);                                             -- bit 1: soma de pp0(1) e pp1(0)
    carry_p  <= pp0(1) AND pp1(0);                                                  -- carry gerado na soma do bit 1

    resultado(2) <= pp1(1) XOR carry_p;                                             -- bit 2: pp1(1) somado ao carry vindo do bit 1
    resultado(3) <= pp1(1) AND carry_p;                                             -- bit 3: carry gerado na soma do bit 2

end arq_mul;                                                                        -- fim da arquitetura