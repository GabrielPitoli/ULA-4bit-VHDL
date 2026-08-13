library IEEE;                                                                        -- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;                                                         -- habilita STD_LOGIC e STD_LOGIC_VECTOR
use IEEE.NUMERIC_STD.ALL;                                                            -- habilita operações numéricas sobre vetores

entity comparador_4bit is                                                            -- declaração da entidade do comparador de 4 bits
    Port (                                                                           
        a   : in  STD_LOGIC_VECTOR(3 downto 0);                                      -- entrada: operando A de 4 bits
        b   : in  STD_LOGIC_VECTOR(3 downto 0);                                      -- entrada: operando B de 4 bits
        equ : out STD_LOGIC;                                                         -- saída: '1' quando a = b
        grt : out STD_LOGIC;                                                         -- saída: '1' quando a > b
        lst : out STD_LOGIC                                                          -- saída: '1' quando a < b
    );                                                                              
end comparador_4bit;                                                                 -- fim da entidade

architecture arq_c4 of comparador_4bit is                                            -- arquitetura comportamental do comparador

    signal eq_bits   : STD_LOGIC_VECTOR(3 downto 0);                                 -- igualdade bit a bit: '1' quando a(i)=b(i) por XNOR
    signal igual : STD_LOGIC;                                                        -- '1' quando todos os 4 pares de bits são iguais

    -- sinais de comparação: avalia do MSB (bit 3) ao LSB (bit 0)
    signal a_gt_b_3 : STD_LOGIC;                                                     -- a > b decidido pelo bit 3 (MSB)
    signal a_lt_b_3 : STD_LOGIC;                                                     -- a < b decidido pelo bit 3 (MSB)
    signal a_gt_b_2 : STD_LOGIC;                                                     -- a > b decidido pelo bit 2 (bit 3 igual nos dois)
    signal a_lt_b_2 : STD_LOGIC;                                                     -- a < b decidido pelo bit 2 (bit 3 igual nos dois)
    signal a_gt_b_1 : STD_LOGIC;                                                     -- a > b decidido pelo bit 1 (bits 3 e 2 iguais)
    signal a_lt_b_1 : STD_LOGIC;                                                     -- a < b decidido pelo bit 1 (bits 3 e 2 iguais)

begin                                                                                -- início da descrição comportamental

    -- XNOR bit a bit: '1' quando os dois bits são iguais
    eq_bits(3) <= NOT (a(3) XOR b(3));                                               -- igualdade no bit 3 
    eq_bits(2) <= NOT (a(2) XOR b(2));                                               -- igualdade no bit 2
    eq_bits(1) <= NOT (a(1) XOR b(1));                                               -- igualdade no bit 1
    eq_bits(0) <= NOT (a(0) XOR b(0));                                               -- igualdade no bit 0 

    igual <= eq_bits(3) AND eq_bits(2) AND eq_bits(1) AND eq_bits(0);                -- todos os pares iguais, a = b
    equ <= igual;                                                                    -- propaga o sinal de igualdade para a saída

    -- comparação no bit 3 (MSB): decide sozinho quando os MSBs diferem
    a_gt_b_3 <= a(3) AND NOT b(3);                                                   -- a(3)=1 e b(3)=0, a maior no MSB
    a_lt_b_3 <= NOT a(3) AND b(3);                                                   -- a(3)=0 e b(3)=1, a menor no MSB

    -- comparação no bit 2: só é relevante se o bit 3 for igual nos dois operandos
    a_gt_b_2 <= eq_bits(3) AND (a(2) AND NOT b(2));                                  -- bit 3 igual e a(2)=1, b(2)=0, a maior
    a_lt_b_2 <= eq_bits(3) AND (NOT a(2) AND b(2));                                  -- bit 3 igual e a(2)=0, b(2)=1, a menor

    -- comparação no bit 1: só é relevante se bits 3 e 2 forem iguais nos dois operandos
    a_gt_b_1 <= eq_bits(3) AND eq_bits(2) AND (a(1) AND NOT b(1));                   -- bits 3,2 iguais e a(1)=1, b(1)=0, a maior
    a_lt_b_1 <= eq_bits(3) AND eq_bits(2) AND (NOT a(1) AND b(1));                   -- bits 3,2 iguais e a(1)=0, b(1)=1, a menor

    -- grt: a > b se qualquer bit mais significativo já decidiu, ou o bit 0 decide se todos os outros forem iguais
    grt <= a_gt_b_3 OR a_gt_b_2 OR a_gt_b_1 OR                                       -- decisão pelos bits 3, 2 ou 1
           (eq_bits(3) AND eq_bits(2) AND eq_bits(1) AND (a(0) AND NOT b(0)));       -- decisão pelo bit 0 com todos os outros iguais

    -- lst: a < b na mesma lógica do bit 3 ao bit 0
    lst <= a_lt_b_3 OR a_lt_b_2 OR a_lt_b_1 OR                                       -- decisão pelos bits 3, 2 ou 1
           (eq_bits(3) AND eq_bits(2) AND eq_bits(1) AND (NOT a(0) AND b(0)));       -- decisão pelo bit 0 com todos os outros iguais

end arq_c4;                                                                          -- fim da arquitetura