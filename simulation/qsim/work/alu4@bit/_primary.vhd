library verilog;
use verilog.vl_types.all;
entity alu4Bit is
    port(
        CarryFlag       : out    vl_logic;
        AluControl      : in     vl_logic_vector(2 downto 0);
        A               : in     vl_logic_vector(3 downto 0);
        B               : in     vl_logic_vector(3 downto 0);
        AluResult       : out    vl_logic_vector(3 downto 0)
    );
end alu4Bit;
