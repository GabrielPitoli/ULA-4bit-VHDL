library IEEE;                                                                        
use IEEE.STD_LOGIC_1164.ALL;                                                         
use IEEE.NUMERIC_STD.ALL;                                                           

entity multiplicador_2x2_tb is                                                          
end multiplicador_2x2_tb;                                                              

architecture arq_mul_tb of multiplicador_2x2_tb is                                     

    component multiplicador_2x2 is                                                     
        Port (                                                                       
            a      : in  STD_LOGIC_VECTOR(1 downto 0);                              
            b      : in  STD_LOGIC_VECTOR(1 downto 0);                              
            resultado : out STD_LOGIC_VECTOR(3 downto 0)                              
        );                                                                          
    end component;                                                                  

    signal tb_a      : STD_LOGIC_VECTOR(1 downto 0) := (others => '0');             
    signal tb_b      : STD_LOGIC_VECTOR(1 downto 0) := (others => '0');            
    signal tb_resultado : STD_LOGIC_VECTOR(3 downto 0);                                

    constant T : time := 20 ns;                                                     

    signal expected : integer;                                                     

begin                                                                                

    DUT: multiplicador_2x2 port map (                                                  
        a      => tb_a,
        b      => tb_b,                                                              
        resultado => tb_resultado                                                          
    );                                                                               

    
    stimulus: process                                                                
        variable va, vb, vprod : integer;                                            
        variable va_slv : STD_LOGIC_VECTOR(1 downto 0);                             
        variable vb_slv : STD_LOGIC_VECTOR(1 downto 0);                            
    begin                                                                            

       
        for ia in 0 to 3 loop                                                        
            for ib in 0 to 3 loop                                                    
                va      := ia;                                                       
                vb      := ib;                                                       
                vprod   := va * vb;                                                  
                va_slv  := std_logic_vector(to_unsigned(va, 2));                     
                vb_slv  := std_logic_vector(to_unsigned(vb, 2));                     
                tb_a <= va_slv;                                                     
                tb_b <= vb_slv;                                                      
                wait for T;                                                          
                                    
            end loop;                                                                
        end loop;                                                                    
       
        tb_a <= "11"; tb_b <= "11"; 
		  wait for T;                                    
       
        
        tb_a <= "10"; tb_b <= "11";
		  wait for T;                                    
        
        tb_a <= "01"; tb_b <= "01"; 
		  wait for T;                                    
       
        tb_a <= "00"; tb_b <= "11"; 
		  wait for T;                                     
       
        tb_a <= "10"; tb_b <= "10"; 
		  wait for T;                                    
               
        wait;                                                                        

    end process stimulus;                                                            

end arq_mul_tb;                                                                      