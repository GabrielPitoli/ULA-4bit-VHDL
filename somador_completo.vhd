library IEEE;                                                                  -- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;                                                   -- habilita o tipo STD_LOGIC

entity somador_completo is                                                     -- declaração da entidade do somador completo
    Port (                                                                         
        a    : in  STD_LOGIC;                                                  -- entrada: bit A
        b    : in  STD_LOGIC;                                                  -- entrada: bit B
        cin  : in  STD_LOGIC;                                                  -- entrada: carry do estágio anterior
        sum  : out STD_LOGIC;                                                  -- saída: resultado da soma
        cout : out STD_LOGIC                                                   -- saída: carry gerado
    );                                                                         
end somador_completo;                                                          -- fim da entidade do somador completo

architecture arq_sc of somador_completo is                                     -- arquitetura comportamental do somador completo
begin                                                                          -- início da descrição comportamental
    sum  <= a XOR b XOR cin;                                                   -- resultado da soma
    cout <= (a AND b) OR (a AND cin) OR (b AND cin);                           -- carry out da soma
end arq_sc;                                                                    -- fim da arquitetura