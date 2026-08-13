library IEEE;                                                                        -- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;                                                         -- habilita STD_LOGIC e STD_LOGIC_VECTOR
use work.ula_package.ALL;                                                            -- importa os componentes da ULA via pacote


-- Entidade top-level para a placa EP4CE115F29C7
-- SW[10 - 7]= A ; SW[6 - 3]= B ; SW[2 - 0]= AluOp
-- HEX0= AluOp ; HEX2= B ; HEX4= A ; HEX6= resultado
-- HEX1, HEX3, HEX5, HEX7 = apagados
-- LEDR[0]= cout ; LEDR[1]=zero ; LEDR[2]=overflow
-- LEDR[3]= Equ  ; LEDR[4]=Grt  ; LEDR[5]=Lst ; LEDR[9 - 6]=apagados


entity top_level is                                                                  -- declaração da entidade top-level 
    Port (                                                                           
        SW   : in  STD_LOGIC_VECTOR(10 downto 0);                                    -- entrada: 11 switches da placa (A, B e AluOp)
        HEX0 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: AluOp
        HEX1 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: apagado
        HEX2 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: operando B
        HEX3 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: apagado
        HEX4 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: operando A
        HEX5 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: apagado
        HEX6 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: resultadoado da ULA
        HEX7 : out STD_LOGIC_VECTOR(6  downto 0);                                    -- display 7 seg: apagado
        LEDR : out STD_LOGIC_VECTOR(9  downto 0)                                     -- LEDs vermelhos: flags da ULA
    );                                                                              
end top_level;                                                                       -- fim da entidade

architecture arq_tl of top_level is                                                  -- arquitetura do top_level

    component ula is                                                                 -- declaração do componente ULA
        Port (                                                                       -- portas da ULA
            a        : in  STD_LOGIC_VECTOR(3 downto 0);                             -- operando A de 4 bits
            b        : in  STD_LOGIC_VECTOR(3 downto 0);                             -- operando B de 4 bits
            alu_op   : in  STD_LOGIC_VECTOR(2 downto 0);                             -- opcode de 3 bits
            resultado   : out STD_LOGIC_VECTOR(3 downto 0);                          -- resultadoado de 4 bits
            zero     : out STD_LOGIC;                                                -- flag zero
            overflow : out STD_LOGIC;                                                -- flag overflow
            cout     : out STD_LOGIC;                                                -- carry out
            equ      : out STD_LOGIC;                                                -- flag a = b
            grt      : out STD_LOGIC;                                                -- flag a > b
            lst      : out STD_LOGIC                                                 -- flag a < b
        );                                                                          
    end component;                                                                   -- fim da declaração do componente ULA

    -- sinais internos que interligam switches, ULA e saídas
    signal sig_a        : STD_LOGIC_VECTOR(3 downto 0);                              -- operando A extraído de SW[10..7]
    signal sig_b        : STD_LOGIC_VECTOR(3 downto 0);                              -- operando B extraído de SW[6..3]
    signal sig_alu_op   : STD_LOGIC_VECTOR(2 downto 0);                              -- opcode extraído de SW[2..0]
    signal sig_resultado   : STD_LOGIC_VECTOR(3 downto 0);                           -- resultadoado calculado pela ULA
    signal sig_zero     : STD_LOGIC;                                                 -- flag zero vinda da ULA
    signal sig_overflow : STD_LOGIC;                                                 -- flag overflow vinda da ULA
    signal sig_cout     : STD_LOGIC;                                                 -- carry out vindo da ULA
    signal sig_equ      : STD_LOGIC;                                                 -- flag equ vinda da ULA (a = b)
    signal sig_grt      : STD_LOGIC;                                                 -- flag grt vinda da ULA (a > b)
    signal sig_lst      : STD_LOGIC;                                                 -- flag lst vinda da ULA (a < b)

    -- converte nibble de 4 bits para 7 segmentos (ativo em nível baixo)
    -- bit6= g, bit5= f, bit4= e, bit3= d, bit2= c, bit1= b, bit0= a
    function to_7seg(nibble : STD_LOGIC_VECTOR(3 downto 0))                          -- função: recebe nibble de 4 bits
        return STD_LOGIC_VECTOR is                                                   -- retorna vetor de 7 bits para o display
        variable seg : STD_LOGIC_VECTOR(6 downto 0);                                 -- variável local com o padrão de segmentos
    begin                                                                           
        case nibble is                                                               -- seleciona o padrão conforme o valor
            when "0000" => seg := "1000000";                                         -- dígito 0
            when "0001" => seg := "1111001";                                         -- dígito 1
            when "0010" => seg := "0100100";                                         -- dígito 2
            when "0011" => seg := "0110000";                                         -- dígito 3
            when "0100" => seg := "0011001";                                         -- dígito 4
            when "0101" => seg := "0010010";                                         -- dígito 5
            when "0110" => seg := "0000010";                                         -- dígito 6
            when "0111" => seg := "1111000";                                         -- dígito 7
            when "1000" => seg := "0000000";                                         -- dígito 8
            when "1001" => seg := "0010000";                                         -- dígito 9
            when "1010" => seg := "0001000";                                         -- dígito A
            when "1011" => seg := "0000011";                                         -- dígito b
            when "1100" => seg := "1000110";                                         -- dígito C
            when "1101" => seg := "0100001";                                         -- dígito d
            when "1110" => seg := "0000110";                                         -- dígito E
            when "1111" => seg := "0001110";                                         -- dígito F
            when others => seg := "1111111";                                         -- display apagado para entrada inválida
        end case;                                                                    
        return seg;                                                                  -- retorna o padrão de segmentos calculado
    end function;                                                                    -- fim da função 

    -- converte AluOp de 3 bits para 7 segmentos preenchendo o MSB com '0'
    function aluop_to_7seg(op : STD_LOGIC_VECTOR(2 downto 0))                        -- função: recebe opcode de 3 bits
        return STD_LOGIC_VECTOR is                                                   -- retorna vetor de 7 bits para o display
    begin                                                                           
        return to_7seg("0" & op);                                                    -- '0' como MSB e chama a função to_7seg
    end function;                                                                    -- fim da função aluop_to_7seg

begin                                                                                -- início da descrição comportamental

    -- extração dos campos dos switches
    sig_a      <= SW(10 downto 7);                                                   -- A: bits 10 a 7 
    sig_b      <= SW(6  downto 3);                                                   -- B: bits 6 a 3 
    sig_alu_op <= SW(2  downto 0);                                                   -- AluOp: bits 2 a 0 

    -- instância da ULA conectada aos sinais internos
    ULA_INST: ula port map (                                                         -- instância nomeada da ULA
        a        => sig_a,                                                           -- operando A
        b        => sig_b,                                                           -- operando B
        alu_op   => sig_alu_op,                                                      -- opcode
        resultado   => sig_resultado,                                                -- resultadoado
        zero     => sig_zero,                                                        -- flag zero
        overflow => sig_overflow,                                                    -- flag overflow
        cout     => sig_cout,                                                        -- carry out
        equ      => sig_equ,                                                         -- flag a = b
        grt      => sig_grt,                                                         -- flag a > b
        lst      => sig_lst                                                          -- flag a < b
    );                                                                               -- fim do port map da ULA

    -- mapeamento dos displays 7 segmentos
    HEX0 <= aluop_to_7seg(sig_alu_op);                                               -- HEX0: exibe o opcode (AluOp)
    HEX1 <= "1111111";                                                               -- HEX1: apagado
    HEX2 <= to_7seg(sig_b);                                                          -- HEX2: exibe o operando B
    HEX3 <= "1111111";                                                               -- HEX3: apagado
    HEX4 <= to_7seg(sig_a);                                                          -- HEX4: exibe o operando A
    HEX5 <= "1111111";                                                               -- HEX5: apagado
    HEX6 <= to_7seg(sig_resultado);                                                  -- HEX6: exibe o resultadoado da ULA
    HEX7 <= "1111111";                                                               -- HEX7: apagado

    -- mapeamento dos LEDs vermelhos: flags aritméticas e de comparação
    LEDR(0) <= sig_cout;                                                             -- LEDR[0]: carry out
    LEDR(1) <= sig_zero;                                                             -- LEDR[1]: resultadoado igual a zero
    LEDR(2) <= sig_overflow;                                                         -- LEDR[2]: overflow
    LEDR(3) <= sig_equ;                                                              -- LEDR[3]: a = b
    LEDR(4) <= sig_grt;                                                              -- LEDR[4]: a > b
    LEDR(5) <= sig_lst;                                                              -- LEDR[5]: a < b
    LEDR(9 downto 6) <= "0000";                                                      -- LEDR[9 - 6]: apagados

end arq_tl;                                                                          -- fim da arquitetura