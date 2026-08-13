library IEEE;                																-- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;  															-- habilita o tipo STD_LOGIC e STD_LOGIC_VECTOR
use work.ula_package.ALL;     															-- importa o package com os componentes da ULA

entity ula is                   															-- declaração da entidade principal
    Port (                      															
        a       : in  STD_LOGIC_VECTOR(3 downto 0); 								-- entrada: operando A de 4 bits
        b       : in  STD_LOGIC_VECTOR(3 downto 0); 								-- entrada: operando B de 4 bits
        alu_op  : in  STD_LOGIC_VECTOR(2 downto 0); 								-- entrada: opcode de 3 bits

        resultado   : out STD_LOGIC_VECTOR(3 downto 0); 							-- saída: resultado da operação
        zero     : out STD_LOGIC;  														-- saída: '1' quando resultado = 0000
        overflow : out STD_LOGIC;  														-- saída: '1' quando há overflow em ADD/SUB
        cout     : out STD_LOGIC;  														-- saída: carry out de ADD/SUB
        equ      : out STD_LOGIC;  														-- saída: '1' quando a = b (COMP)
        grt      : out STD_LOGIC;  														-- saída: '1' quando a > b (COMP)
        lst      : out STD_LOGIC   														-- saída: '1' quando a < b (COMP)
    );                                                                    
end ula;                                                                   -- fim da entidade

architecture arq_ula of ula is                                             -- arquitetura comportamental da entidade ula

    -- sinais internos do somador
    signal resultado_soma  : STD_LOGIC_VECTOR(3 downto 0);                 -- resultado calculado 
    signal soma_cout    : STD_LOGIC;                                       -- carry out gerado 
    signal soma_ovf     : STD_LOGIC;                                       -- overflow gerado 

    -- sinais auxiliares de ADD/SUB
    signal b_inv       : STD_LOGIC_VECTOR(3 downto 0);                     -- armazena NOT b para uso na subtração
    signal somador_cin   : STD_LOGIC;                                      -- carry in do somador: 0=ADD / 1=SUB
    signal b_somador : STD_LOGIC_VECTOR(3 downto 0);                       -- b (ADD) ou NOT b (SUB)

    -- sinal interno do multiplicador
    signal mul_resultado  : STD_LOGIC_VECTOR(3 downto 0);                  -- resultado do multiplicador 2x2

    -- sinais internos do comparador
    signal comp_equ    : STD_LOGIC;                                        -- saída equ 
    signal comp_grt    : STD_LOGIC;                                        -- saída grt 
    signal comp_lst    : STD_LOGIC;                                        -- saída lst 

    -- sinais das operações lógicas
    signal and_resultado  : STD_LOGIC_VECTOR(3 downto 0);                  -- resultado de a AND b
    signal or_resultado   : STD_LOGIC_VECTOR(3 downto 0);                  -- resultado de a OR b
    signal not_resultado  : STD_LOGIC_VECTOR(3 downto 0);                  -- resultado de NOT b

    -- saídas selecionadas pelo mux final
    signal resultado_mux  : STD_LOGIC_VECTOR(3 downto 0);                  -- resultado escolhido pelo mux de saída
    signal cout_mux    : STD_LOGIC;                                        -- cout escolhido pelo mux de saída
    signal ovf_mux     : STD_LOGIC;                                        -- overflow escolhido pelo mux de saída

begin                                                                      -- início da descrição comportamental

    and_resultado <= a AND b;                                              -- calcula a AND b 
    or_resultado  <= a OR  b;                                              -- calcula a OR b 
    not_resultado <= NOT b;                                                -- calcula NOT b 

    b_inv       <= NOT b;                                                  -- inverte todos os bits de b para o complemento de 2
    somador_cin   <= alu_op(0);                                            -- bit 0 do opcode vira cin: ADD(100)=0, SUB(101)=1
    b_somador <= b_inv when alu_op = "101" else b;                         -- SUB usa NOT b, ADD usa b 

    SOMADOR: somador_4bit port map (                                       -- instância do somador de 4 bits
        a      => a,                                                       -- operando A conectado à entrada a
        b      => b_somador,                                               -- operando B: b ou NOT b 
        cin    => somador_cin,                                             -- carry in: 0 para ADD, 1 para SUB
        resultado => resultado_soma,                                       -- resultado da soma/subtração
        cout   => soma_cout,                                               -- carry out da operação
        ovf    => soma_ovf                                                 -- overflow da operação
    );                                                                     

    MUL: multiplicador_2x2 port map (                                      -- instância do multiplicador 2x2
        a      => a(1 downto 0),                                           -- 2 bits de a
        b      => b(1 downto 0),                                           -- 2 bits de b
        resultado => mul_resultado                                         -- resultado de 4 bits da multiplicação
    );                                                                     -- fim do port map do multiplicador

    COMP: comparador_4bit port map (                                       -- instância do comparador de 4 bits
        a   => a,                                                          -- operando A conectado ao comparador
        b   => b,                                                          -- operando B conectado ao comparador
        equ => comp_equ,                                                   -- sinal interno: a = b
        grt => comp_grt,                                                   -- sinal interno: a > b
        lst => comp_lst                                                    -- sinal interno: a < b
    );                                                                     -- fim do port map do comparador

    process(alu_op, and_resultado, or_resultado, not_resultado,            -- opcode e todos os resultados
            resultado_soma, mul_resultado, soma_cout, soma_ovf)           
    begin                                                                  -- início do corpo do processo
        case alu_op is                                                     -- seleciona operação com base no opcode
            when "000" =>                                                  -- opcode 000: NOP, nenhuma operação
                resultado_mux <= "0000";                                   -- resultado zerado
                cout_mux   <= '0';                                         -- cout zerado
                ovf_mux    <= '0';                                         -- overflow zerado

            when "001" =>                                                  -- opcode 001: AND lógico bit a bit
                resultado_mux <= and_resultado;                            -- resultado do AND
                cout_mux   <= '0';                                         -- AND não gera carry
                ovf_mux    <= '0';                                         -- AND não gera overflow

            when "010" =>                                                  -- opcode 010: OR lógico bit a bit
                resultado_mux <= or_resultado;                             -- resultado do OR
                cout_mux   <= '0';                                         -- OR não gera carry
                ovf_mux    <= '0';                                         -- OR não gera overflow

            when "011" =>                                                  -- opcode 011: NOT de b bit a bit
                resultado_mux <= not_resultado;                            -- resultado do NOT
                cout_mux   <= '0';                                         -- NOT não gera carry
                ovf_mux    <= '0';                                         -- NOT não gera overflow

            when "100" =>                                                  -- opcode 100: ADD (a + b)
                resultado_mux <= resultado_soma;                           -- resultado da soma
                cout_mux   <= soma_cout;                                   -- carry out da soma
                ovf_mux    <= soma_ovf;                                    -- overflow da soma

            when "101" =>                                                  -- opcode 101: SUB (a - b por meio do complemento de 2)
                resultado_mux <= resultado_soma;                           -- resultado da subtração
                cout_mux   <= soma_cout;                                   -- carry out da subtração
                ovf_mux    <= soma_ovf;                                    -- overflow da subtração

            when "110" =>                                                  -- opcode 110: MUL (a × b)
                resultado_mux <= mul_resultado;                            -- resultado da multiplicação
                cout_mux   <= '0';                                         -- MUL não usa cout
                ovf_mux    <= '0';                                         -- MUL não usa overflow

            when "111" =>                                                  -- opcode 111: COMP (comparação entre a e b)
                resultado_mux <= "0000";                                   -- resultado não é usado em COMP
                cout_mux   <= '0';                                         -- cout não é usado em COMP
                ovf_mux    <= '0';                                         -- overflow não é usado em COMP

            when others =>                                                 -- opcode inválido: zera todas as saídas
                resultado_mux <= "0000";                                   -- resultado zerado
                cout_mux   <= '0';                                         -- cout zerado
                ovf_mux    <= '0';                                         -- overflow zerado 
        end case;                                                          -- fim do case
    end process;                                                           -- fim do processo do mux

    resultado   <= resultado_mux;                                          -- conecta resultado_mux à saída resultado
    cout     <= cout_mux;                                                  -- conecta cout_mux à saída cout
    overflow <= ovf_mux;                                                   -- conecta ovf_mux à saída overflow

    zero <= '1' when resultado_mux = "0000" else '0';                      -- flag zero: '1' somente quando resultado é 0000

    equ <= comp_equ when alu_op = "111" else '0';                          -- equ só é propagada quando opcode = COMP
    grt <= comp_grt when alu_op = "111" else '0';                          -- grt só é propagada quando opcode = COMP
    lst <= comp_lst when alu_op = "111" else '0';                          -- lst só é propagada quando opcode = COMP

end arq_ula;                                                               -- fim da arquitetura