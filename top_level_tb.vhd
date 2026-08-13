library IEEE;                                                                       
use IEEE.STD_LOGIC_1164.ALL;                                                        
use IEEE.NUMERIC_STD.ALL;                                                           
entity top_level_tb is                                                              
end top_level_tb;                                                                    

architecture arq_tl_tb of top_level_tb is                                            

    component top_level is                                                          
        Port (                                                                      
            SW   : in  STD_LOGIC_VECTOR(10 downto 0);                                
            HEX0 : out STD_LOGIC_VECTOR(6 downto 0);                                 
            HEX1 : out STD_LOGIC_VECTOR(6 downto 0);                                
            HEX2 : out STD_LOGIC_VECTOR(6 downto 0);                                
            HEX3 : out STD_LOGIC_VECTOR(6 downto 0);                                 
            HEX4 : out STD_LOGIC_VECTOR(6 downto 0);                                
            HEX5 : out STD_LOGIC_VECTOR(6 downto 0);                                 
            HEX6 : out STD_LOGIC_VECTOR(6 downto 0);                                 
            HEX7 : out STD_LOGIC_VECTOR(6 downto 0);                                 
            LEDR : out STD_LOGIC_VECTOR(9 downto 0)                                  
        );                                                                           
    end component;                                                                   
    signal tb_SW   : STD_LOGIC_VECTOR(10 downto 0) := (others => '0');
    signal tb_HEX0 : STD_LOGIC_VECTOR(6 downto 0);                                  
    signal tb_HEX1 : STD_LOGIC_VECTOR(6 downto 0);                                  
    signal tb_HEX2 : STD_LOGIC_VECTOR(6 downto 0);                                   
    signal tb_HEX3 : STD_LOGIC_VECTOR(6 downto 0);                                   
    signal tb_HEX4 : STD_LOGIC_VECTOR(6 downto 0);                                  
    signal tb_HEX5 : STD_LOGIC_VECTOR(6 downto 0);                                   
    signal tb_HEX6 : STD_LOGIC_VECTOR(6 downto 0);                                  
    signal tb_HEX7 : STD_LOGIC_VECTOR(6 downto 0);                                  
    signal tb_LEDR : STD_LOGIC_VECTOR(9 downto 0);                                  

    constant SEG_OFF : STD_LOGIC_VECTOR(6 downto 0) := "1111111";                    
    constant T       : time := 30 ns;                                                

   
    function make_sw(                                                               
        a_val  : STD_LOGIC_VECTOR(3 downto 0);                                       
        b_val  : STD_LOGIC_VECTOR(3 downto 0);                                       
        op_val : STD_LOGIC_VECTOR(2 downto 0)                                      
    ) return STD_LOGIC_VECTOR is                                                    
    begin                                                                         
        return a_val & b_val & op_val;                                               
    end function;                                                                    

begin                                                                                
    DUT: top_level port map (                                                      
        SW   => tb_SW,                                                               
        HEX0 => tb_HEX0,                                                            
        HEX1 => tb_HEX1,                                                            
        HEX2 => tb_HEX2,                                                            
        HEX3 => tb_HEX3,                                                             
        HEX4 => tb_HEX4,                                                          
        HEX5 => tb_HEX5,                                                           
        HEX6 => tb_HEX6,                                                             
        HEX7 => tb_HEX7,                                                           
        LEDR => tb_LEDR                                                              
    );                                                                              

    stimulus: process                                                               
    begin                                                                          
        tb_SW <= make_sw("0000", "0000", "000");                                    
        wait for T;                                                                  
				
        tb_SW <= make_sw("0101", "0011", "000"); wait for T;                         
        tb_SW <= make_sw("0101", "0011", "001"); wait for T;                        
        tb_SW <= make_sw("0101", "0011", "010"); wait for T;                        
        tb_SW <= make_sw("0101", "0011", "011"); wait for T;                         
        tb_SW <= make_sw("0101", "0011", "100"); wait for T;                         
        tb_SW <= make_sw("0101", "0011", "101"); wait for T;                         
        tb_SW <= make_sw("0101", "0011", "110"); wait for T;                         
        tb_SW <= make_sw("0101", "0011", "111"); wait for T;                        

        
        tb_SW <= make_sw("0000", "0000", "100");                                    
        wait for T;                                                                 
  
        tb_SW <= make_sw("1111", "0001", "100");                                    
        wait for T;                                                                 
      
        for op in 0 to 7 loop                                                        
            tb_SW <= make_sw("1111", "1111",                                        
                             std_logic_vector(to_unsigned(op, 3)));                 
            wait for T;                                                             
        
        end loop;                                                                    
             
        wait;                                                                        

    end process stimulus;                                                            

end arq_tl_tb;                                                                     