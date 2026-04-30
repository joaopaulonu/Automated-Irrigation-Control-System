library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Irrigador is
    port(
		  SW: in std_logic_vector (1 downto 0); --Entrada de nível de falta de umidade
		  KEY: in std_logic_vector (0 downto 0); --Botão de ínicio da irrigação
        CLOCK_50     : in std_logic; --Clock da maquina de 50MHz
        HEX0: out std_logic_vector (6 downto 0); --Display númerico Hexadecimal
		  HEX1: out std_logic_vector (6 downto 0);
		  LEDR: out std_logic_vector (0 downto 0) --sinal luminoso para mostrar que representa a siada para os irrigadores
    );
end entity;

architecture bhv of Irrigador is
	 -- Signals para divisão da frequência do clock
    signal count : integer range 0 to 49999999 := 0;
	 signal tick: std_logic := '0';
	 -- Signals para limite de tempo e sinal interno para os irrigadores 
	 signal tempo : integer range 0 to 40 :=0;
	 signal irrigando: std_logic := '0';
	 --inteiros para representar a dezena e a unidade para representarção do display
	 signal dezena : integer range 0 to 9;
	 signal unidade : integer range 0 to 9;

begin
	 --Inicia o processo no Clock da máquina
    process(CLOCK_50)
    begin
			if rising_edge(CLOCK_50) then --toda vez que há uma altereção no clock
				
				if count = 49999999 then --ele verifica o contador para ver se chegou no 50.000.000, 50Mhz => 1hz
					count <= 0;
					tick <= '1'; --Se chegou, zera o contador e o tick conta '1'. representando a passagem de 1 segundo
				else
					count <= count + 1; -- Se n, soma 1 no contador e tick fica '0'. Representando a passagem de 0 segundos
					tick <= '0';
				end if;
				
				if KEY(0) = '0' AND irrigando = '0' then -- transformado o clock de 50Mhz para 1hz verifico se deseja iniciar a irrigagem
				
					case SW is -- verifico o nível de entrada e entrego diferentes valores de tempo de irrigação
						when "00" => tempo <= 5;
						when "01" => tempo <= 10;
						when "10" => tempo <= 20;
						when "11" => tempo <= 30;
						when others => tempo <= 5;
					end case;
					
					irrigando <= '1'; --Liga os irrigadores
					
				elsif tick = '1' AND irrigando = '1' then --se os irrigadores estiverem ligados e passou um segundo
					
					if tempo > 0 then --verifica se o tempo é maior que 0, se sim subtrai 1 do tempo
						tempo <= tempo - 1;
					else --Se n, desliga os irrigadores e zera o tempo
						irrigando <= '0';
						tempo <= 0;
					end if;
				
				end if;
				
         end if;
    end process;
	 
	 LEDR(0) <= irrigando; --quando irrigadores ligados, ligamos o LEDR(0) para simbolizar o funcionamento e saída do sinal de ligado
	 
	 dezena <= tempo/10; --pegamos o valor de dezena do tempo
	 unidade <= tempo mod 10; --pegamos o valor de unidade do tempo
	 
	 with unidade select --Exibe no display HEX0 o valor da unidade
		HEX0<="1000000" when 0,
                "1111001" when 1,
                "0100100" when 2,
                "0110000" when 3,
                "0011001" when 4,
                "0010010" when 5,
                "0000010" when 6,
                "1111000" when 7, 
                "0000000" when 8, 
                "0010000" when 9, 
                "1111111" when others;
	 
	 with dezena select --Exibe no display HEX1 o valor da dezena
		HEX1<="1000000" when 0,
                "1111001" when 1,
                "0100100" when 2,
                "0110000" when 3,
                "0011001" when 4,
                "0010010" when 5,
                "0000010" when 6,
                "1111000" when 7, 
                "0000000" when 8, 
                "0010000" when 9, 
                "1111111" when others;
					 


end architecture bhv;
