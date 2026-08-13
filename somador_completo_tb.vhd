library IEEE;                                                                        
use IEEE.STD_LOGIC_1164.ALL;                                                         

entity somador_completo_tb is                                                              
end somador_completo_tb;                                                                   

architecture arq_sc_tb of somador_completo_tb is                                         

    component somador_completo is                                                          
        Port (                                                                      
            a    : in  STD_LOGIC;                                                    
            b    : in  STD_LOGIC;                                                   
            cin  : in  STD_LOGIC;                                                    
            sum  : out STD_LOGIC;                                                    
            cout : out STD_LOGIC                                                     
        );                                                                           
    end component;                                                                   

    signal tb_a    : STD_LOGIC := '0';                                               
    signal tb_b    : STD_LOGIC := '0';                                               
    signal tb_cin  : STD_LOGIC := '0';                                               
    signal tb_sum  : STD_LOGIC;                                                      
    signal tb_cout : STD_LOGIC;                                                      

    constant T : time := 20 ns;                                                      
begin                                                                                

    DUT: somador_completo port map (                                                       
        a    => tb_a,                                                                
        b    => tb_b,                                                                
        cin  => tb_cin,                                                              
        sum  => tb_sum,                                                              
        cout => tb_cout                                                              
    );                                                                               

	 
    stimulus: process                                                                
    begin                                                                            

        
        tb_a <= '0'; tb_b <= '0'; tb_cin <= '0';                                    
        wait for T;                                                                                                                          

        
        tb_a <= '0'; tb_b <= '0'; tb_cin <= '1';                                    
        wait for T;                                                                  

       
        tb_a <= '0'; tb_b <= '1'; tb_cin <= '0';                                    
        wait for T;                                                                  

        
        tb_a <= '0'; tb_b <= '1'; tb_cin <= '1';                                   
        wait for T;                                                                  
        
        tb_a <= '1'; tb_b <= '0'; tb_cin <= '0';                                   
        wait for T;                                                                  

        
        tb_a <= '1'; tb_b <= '0'; tb_cin <= '1';                                    
        wait for T;                                                                 

        
        tb_a <= '1'; tb_b <= '1'; tb_cin <= '0';                                    
        wait for T;                                                                 

 
        tb_a <= '1'; tb_b <= '1'; tb_cin <= '1';                                    
        wait for T;                                                                 
            
        wait;                                                                       

    end process stimulus;                                                            

end arq_sc_tb;                                                                     