library IEEE;                                                                        
use IEEE.STD_LOGIC_1164.ALL;                                                         
use IEEE.NUMERIC_STD.ALL;                                                            

entity comparador_4bit_tb is                                                         
end comparador_4bit_tb;                                                              

architecture arq_c4_tb of comparador_4bit_tb is                                    

    component comparador_4bit is                                                     
        Port (                                                                       
            a   : in  STD_LOGIC_VECTOR(3 downto 0);                                 
            b   : in  STD_LOGIC_VECTOR(3 downto 0);                                 
            equ : out STD_LOGIC;                                                     
            grt : out STD_LOGIC;                                                     
            lst : out STD_LOGIC                                                      
        );                                                                           
    end component;                                                                   

    signal tb_a   : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');                
    signal tb_b   : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');                
    signal tb_equ : STD_LOGIC;                                                       
    signal tb_grt : STD_LOGIC;                                                       
    signal tb_lst : STD_LOGIC;                                                       

    constant T : time := 20 ns;                                                      

    procedure check(                                                                 
        a_val   : in STD_LOGIC_VECTOR(3 downto 0);                                  
        b_val   : in STD_LOGIC_VECTOR(3 downto 0);                                  
        exp_equ : in STD_LOGIC;                                                      
        exp_grt : in STD_LOGIC;                                                      
        exp_lst : in STD_LOGIC;                                                     
        equ_out : in STD_LOGIC;                                                      
        grt_out : in STD_LOGIC;                                                      
        lst_out : in STD_LOGIC;                                                      
        test_id : in string                                                          
    ) is                                                                             
    begin                                                                            
        assert (equ_out = exp_equ and grt_out = exp_grt and lst_out = exp_lst)      
            report "FALHA " & test_id &
                   ": a=" & integer'image(to_integer(unsigned(a_val))) &
                   " b=" & integer'image(to_integer(unsigned(b_val))) &
                   " | esperado equ=" & std_logic'image(exp_equ) &
                   " grt=" & std_logic'image(exp_grt) &
                   " lst=" & std_logic'image(exp_lst) &
                   " | obtido equ=" & std_logic'image(equ_out) &
                   " grt=" & std_logic'image(grt_out) &
                   " lst=" & std_logic'image(lst_out)
            severity error;                                                          
    end procedure;                                                                   

begin                                                                                

    DUT: comparador_4bit port map (                                                  
        a   => tb_a,                                                                 
        b   => tb_b,                                                                 
        equ => tb_equ,                                                               
        grt => tb_grt,                                                               
        lst => tb_lst                                                                
    );                                                                               

    stimulus: process                                                                
    begin                                                                            

        
        tb_a <= "0000"; tb_b <= "0000"; wait for T;                                 
        check("0000","0000",'1','0','0', tb_equ, tb_grt, tb_lst, "1.1");           

        tb_a <= "0111"; tb_b <= "0111"; wait for T;                                 
        check("0111","0111",'1','0','0', tb_equ, tb_grt, tb_lst, "1.2");            

        tb_a <= "1111"; tb_b <= "1111"; wait for T;                                 
        check("1111","1111",'1','0','0', tb_equ, tb_grt, tb_lst, "1.3");            

        tb_a <= "1010"; tb_b <= "1010"; wait for T;                                 
        check("1010","1010",'1','0','0', tb_equ, tb_grt, tb_lst, "1.4");            

        tb_a <= "0001"; tb_b <= "0000"; wait for T;                                 
        check("0001","0000",'0','1','0', tb_equ, tb_grt, tb_lst, "2.1");            

        tb_a <= "1000"; tb_b <= "0111"; wait for T;                                 
        check("1000","0111",'0','1','0', tb_equ, tb_grt, tb_lst, "2.2");            

        tb_a <= "1111"; tb_b <= "0000"; wait for T;                                 
        check("1111","0000",'0','1','0', tb_equ, tb_grt, tb_lst, "2.3");            

        tb_a <= "0110"; tb_b <= "0101"; wait for T;                                 
        check("0110","0101",'0','1','0', tb_equ, tb_grt, tb_lst, "2.4");            

        tb_a <= "1001"; tb_b <= "1000"; wait for T;                                 
        check("1001","1000",'0','1','0', tb_equ, tb_grt, tb_lst, "2.5");            

        tb_a <= "0000"; tb_b <= "0001"; wait for T;                                 
        check("0000","0001",'0','0','1', tb_equ, tb_grt, tb_lst, "3.1");            

        tb_a <= "0111"; tb_b <= "1000"; wait for T;                                 
        check("0111","1000",'0','0','1', tb_equ, tb_grt, tb_lst, "3.2");            

        tb_a <= "0000"; tb_b <= "1111"; wait for T;                                 
        check("0000","1111",'0','0','1', tb_equ, tb_grt, tb_lst, "3.3");            

        tb_a <= "0101"; tb_b <= "0110"; wait for T;                                 
        check("0101","0110",'0','0','1', tb_equ, tb_grt, tb_lst, "3.4");            

        tb_a <= "1100"; tb_b <= "1101"; wait for T;                                 
        check("1100","1101",'0','0','1', tb_equ, tb_grt, tb_lst, "3.5");            

        tb_a <= "1110"; tb_b <= "1101"; wait for T;                                 
        check("1110","1101",'0','1','0', tb_equ, tb_grt, tb_lst, "4.1");            

        tb_a <= "0001"; tb_b <= "1110"; wait for T;                                 
        check("0001","1110",'0','0','1', tb_equ, tb_grt, tb_lst, "4.2");            
         
        wait;                                                                        

    end process stimulus;                                                            

end arq_c4_tb;                                                                      