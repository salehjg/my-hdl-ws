library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_tb is end entity;

architecture sim of counter_tb is
  constant WIDTH : positive := 4;
  signal clk   : std_logic := '0';
  signal rst   : std_logic := '1';
  signal en    : std_logic := '0';
  signal count : std_logic_vector(WIDTH-1 downto 0);
begin
  dut : entity work.counter
    generic map (WIDTH => WIDTH)
    port map (clk => clk, rst => rst, en => en, count => count);

  clk <= not clk after 5 ns;   -- 100 MHz free-running clock

  stim : process
  begin
    rst <= '1'; en <= '0';
    wait for 12 ns;
    rst <= '0'; en <= '1';
    wait for 100 ns;
    assert unsigned(count) > 0
      report "counter did not increment" severity failure;
    report "counter_tb PASS" severity note;
    std.env.stop;             -- VHDL-2008: end the simulation
  end process;
end architecture;
