import spi_package::*;
import uvm_pkg::*;
module spi_clk;
bit clk=0;
logic reset;
 
spi_interface int1 (clk, reset);
initial begin
uvm_config_db#(virtual spi_interface)::set(null,"*driver_h","vif",int1);
end
initial begin
forever
#1 clk=~clk;
end
initial begin
reset=0;
repeat(10) @(posedge clk);
reset=1;
end
initial begin
$dumpfile("dump.vcd");
$dumpvars;
end
initial begin
run_test("spi_test");
end
endmodule
