library IEEE;                                                                       -- importa a biblioteca padrão IEEE
use IEEE.STD_LOGIC_1164.ALL;                                                        -- habilita STD_LOGIC e STD_LOGIC_VECTOR

entity somador_4bit is                                                              -- declaração da entidade do somador de 4 bits
    Port (                                                                          
        a      : in  STD_LOGIC_VECTOR(3 downto 0);                                  -- entrada: operando A de 4 bits
        b      : in  STD_LOGIC_VECTOR(3 downto 0);                                  -- entrada: operando B de 4 bits
        cin    : in  STD_LOGIC;                                                     -- entrada: carry in (0=ADD, 1=SUB por meio do complemento de 2)
        resultado : out STD_LOGIC_VECTOR(3 downto 0);                               -- saída: resultado da soma de 4 bits
        cout   : out STD_LOGIC;                                                     -- saída: carry out gerado
        ovf    : out STD_LOGIC                                                      -- saída: overflow para operações sinalizadas
    );                                                                              
end somador_4bit;                                                                   -- fim da entidade do somador de 4 bits

architecture arq_s4 of somador_4bit is                                              -- arquitetura comportamental do somador de 4 bits

    component somador_completo is                                                   -- declaração do componente somador completo de 1 bit
        Port (                                                                      -- portas do somador_completo
            a    : in  STD_LOGIC;                                                   -- bit de entrada A
            b    : in  STD_LOGIC;                                                   -- bit de entrada B
            cin  : in  STD_LOGIC;                                                   -- carry de entrada
            sum  : out STD_LOGIC;                                                   -- resultado da soma
            cout : out STD_LOGIC                                                    -- carry out
        );                                                                          
    end component;                                                                  -- fim da declaração do componente

    signal carry : STD_LOGIC_VECTOR(4 downto 0);                                    -- vetor de carries intermediários (carry(0)=cin, carry(4)=cout)

begin                                                                               -- início da descrição comportamental

    carry(0) <= cin;                                                                -- carry inicial recebe cin (1 para SUB, 0 para ADD)

    -- encadeamento dos 4 somador_completo em ripple carry
    FA0: somador_completo port map (a => a(0), b => b(0), cin => carry(0), sum => resultado(0), cout => carry(1));  -- bit 0 
    FA1: somador_completo port map (a => a(1), b => b(1), cin => carry(1), sum => resultado(1), cout => carry(2));  -- bit 1
    FA2: somador_completo port map (a => a(2), b => b(2), cin => carry(2), sum => resultado(2), cout => carry(3));  -- bit 2
    FA3: somador_completo port map (a => a(3), b => b(3), cin => carry(3), sum => resultado(3), cout => carry(4));  -- bit 3

    cout <= carry(4);                                                            -- carry out final gerado do MSB
    ovf  <= carry(4) XOR carry(3);                                               -- overflow que ocorre quando carry(4) é diferente de carry(3)

end arq_s4;                                                                      -- fim da arquitetura