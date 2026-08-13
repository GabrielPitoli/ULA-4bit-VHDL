library IEEE;                                                                        
use IEEE.STD_LOGIC_1164.ALL;                                                         
use IEEE.NUMERIC_STD.ALL;                                                           
entity somador_4bit_tb is                                                              
end somador_4bit_tb;                                                                   
architecture arq_s4_tb of somador_4bit_tb is                                         

    component somador_4bit is                                                          
        Port (                                                                       
            a      : in  STD_LOGIC_VECTOR(3 downto 0);                              
            b      : in  STD_LOGIC_VECTOR(3 downto 0);                              
            cin    : in  STD_LOGIC;                                                  
            resultado : out STD_LOGIC_VECTOR(3 downto 0);                              
            cout   : out STD_LOGIC;                                                  
            ovf    : out STD_LOGIC                                                   
        );                                                                           
    end component;                                                                 

    signal tb_a      : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');             
    signal tb_b      : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');             
    signal tb_cin    : STD_LOGIC := '0';                                  
    signal tb_resultado : STD_LOGIC_VECTOR(3 downto 0);                         
    signal tb_cout   : STD_LOGIC;                                                
    signal tb_ovf    : STD_LOGIC;                                                   

    constant T : time := 20 ns;                                                    

begin                                                                               

    DUT: somador_4bit port map (                                                
        a      => tb_a,                                                         
        b      => tb_b,                                                             
        cin    => tb_cin,                                                            
        resultado => tb_resultado,                                                      
        cout   => tb_cout,                                                           
        ovf    => tb_ovf                                                             
    );                                                                            

    stimulus: process                                                               
    begin                                                                         

        tb_a <= "0000"; tb_b <= "0000"; tb_cin <= '0';                              
        wait for T;                                                                
     
        tb_a <= "0011"; tb_b <= "0100"; tb_cin <= '0';                            
        wait for T;                                                                  
        
        tb_a <= "0101"; tb_b <= "0101"; tb_cin <= '0';                              
        wait for T;                                                                
        
        tb_a <= "1111"; tb_b <= "0001"; tb_cin <= '0';                              
        wait for T;                                                                 
        
        tb_a <= "1111"; tb_b <= "1111"; tb_cin <= '0';                             
        wait for T;                                                               
       
        tb_a <= "0111"; tb_b <= "0001"; tb_cin <= '0';                            
        wait for T;                                                            
        
        tb_a <= "1000"; tb_b <= "1111"; tb_cin <= '0';                              
        wait for T;                                                                 
        
        tb_a <= "0101"; tb_b <= "1100"; tb_cin <= '1';                              
        wait for T;                                                                  
        
        tb_a <= "1000"; tb_b <= "0111"; tb_cin <= '1';                            
        wait for T;                                                                
        
        tb_a <= "1111"; tb_b <= "0000"; tb_cin <= '1';                           
        wait for T;                                                                
              
        wait;                                                                        
    end process stimulus;                                                           

end arq_s4_tb;                                                                      