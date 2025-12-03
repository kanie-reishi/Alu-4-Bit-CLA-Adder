library verilog;
use verilog.vl_types.all;
entity alu4Bit_vlg_check_tst is
    port(
        AluResult       : in     vl_logic_vector(3 downto 0);
        CarryFlag       : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end alu4Bit_vlg_check_tst;
