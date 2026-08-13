library IEEE;                                                                       
use IEEE.STD_LOGIC_1164.ALL;                                                       
use IEEE.NUMERIC_STD.ALL;                                                            
entity ula_tb is                                                                     
  
end ula_tb;      
                                                                   
architecture arq_ula_tb of ula_tb is                                                

    component ula is                                                              
        Port (                                                                       
            a        : in  STD_LOGIC_VECTOR(3 downto 0);                      
            b        : in  STD_LOGIC_VECTOR(3 downto 0);                            
            alu_op   : in  STD_LOGIC_VECTOR(2 downto 0);                     
            resultado   : out STD_LOGIC_VECTOR(3 downto 0);                          
            zero     : out STD_LOGIC;                                              
            overflow : out STD_LOGIC;                                              
            cout     : out STD_LOGIC;                                               
            equ      : out STD_LOGIC;                                               
            grt      : out STD_LOGIC;                                              
            lst      : out STD_LOGIC                                                
        );                                                                          
    end component;                                                                   

    signal tb_a        : STD_LOGIC_VECTOR(3 downto 0) := "0000";                   
    signal tb_b        : STD_LOGIC_VECTOR(3 downto 0) := "0000";                    
    signal tb_alu_op   : STD_LOGIC_VECTOR(2 downto 0) := "000";                     

    signal tb_resultado   : STD_LOGIC_VECTOR(3 downto 0);                              
    signal tb_zero     : STD_LOGIC;                                                  
    signal tb_overflow : STD_LOGIC;                                                  
    signal tb_cout     : STD_LOGIC;                                                
    signal tb_equ      : STD_LOGIC;                                                 
    signal tb_grt      : STD_LOGIC;                                              
    signal tb_lst      : STD_LOGIC;                                                  

    constant T : time := 20 ns;                                                     

begin                                                                                

    DUT: ula port map (                                                             
        a        => tb_a,                                                            
        b        => tb_b,                                                           
        alu_op   => tb_alu_op,                                                      
        resultado   => tb_resultado,                                                       
        zero     => tb_zero,                                                         
        overflow => tb_overflow,                                                     
        cout     => tb_cout,                                                         
        equ      => tb_equ,                                                          
        grt      => tb_grt,                                                          
        lst      => tb_lst                                                           
    );                                                                               

    process                                                                          
    begin                                                                         

        tb_a <= "0101"; tb_b <= "0011"; tb_alu_op <= "000";                         
        wait for T;                                                              
       
        tb_a <= "1010"; tb_b <= "1100"; tb_alu_op <= "001";                         
        wait for T;                                                                         
      
        tb_a <= "1010"; tb_b <= "1100"; tb_alu_op <= "010";                        
        wait for T;                                                                 
        
        tb_a <= "0000"; tb_b <= "1010"; tb_alu_op <= "011";                         
        wait for T;                                                                
           
        tb_a <= "0011"; tb_b <= "0100"; tb_alu_op <= "100";                        
        wait for T;                                                                
        
        tb_a <= "1111"; tb_b <= "0001"; tb_alu_op <= "100";                         
        wait for T;                                                                  
        
        tb_a <= "0111"; tb_b <= "0001"; tb_alu_op <= "100";                         
        wait for T;                                                                 
       
        tb_a <= "0111"; tb_b <= "0011"; tb_alu_op <= "101";                         
        wait for T;                                                                 
        
        tb_a <= "0011"; tb_b <= "0111"; tb_alu_op <= "101";                         
        wait for T;                                                                  
        
        tb_a <= "0011"; tb_b <= "0010"; tb_alu_op <= "110";                       
        wait for T;                                                                
        
        tb_a <= "0011"; tb_b <= "0011"; tb_alu_op <= "110";                       
        wait for T;                                                                 
     
        tb_a <= "0101"; tb_b <= "0101"; tb_alu_op <= "111";                         
        wait for T;                                                                
        
        tb_a <= "1010"; tb_b <= "0101"; tb_alu_op <= "111";                        
        wait for T;                                                                
      
        tb_a <= "0011"; tb_b <= "1100"; tb_alu_op <= "111";                        
        wait for T;                                                               
        
        tb_a <= "0000"; tb_b <= "0000"; tb_alu_op <= "100";                         
        wait for T;                                                                 
                       
        wait;                                                                        

    end process;                                                                     

end arq_ula_tb;                                                                      