class spi_driver extends uvm_driver#(spi_sequence_item);
`uvm_component_utils(spi_driver)

virtual spi_interface if1;
function new (string name ="spi_driver", uvm_component parent=null);
super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db#(virtual spi_interface)::get(this,"", "vif", if1))
begin
`uvm_fatal("run","RF");
end
else
begin
`uvm_info("hii4","interface get is done",UVM_NONE);
end

`uvm_info("Hello1","Build phase",UVM_NONE);
endfunction

virtual function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
`uvm_info("Hello2","connect phase",UVM_NONE);
endfunction
virtual function void end_of_elaboration_phase(uvm_phase phase);
super.end_of_elaboration_phase(phase);
`uvm_info("Hello3"," End of Elaboration phase",UVM_NONE);
endfunction

virtual function void start_of_simulation_phase(uvm_phase phase);
super.start_of_simulation_phase(phase);
`uvm_info("Hello4","start of simulation phase",UVM_NONE);
endfunction

task run_phase(uvm_phase phase);
super.run_phase(phase);
`uvm_info("hello5","run phase", UVM_NONE);
seq_item_port.get_next_item(req);
`uvm_info("hello5","get next item", UVM_NONE);
req.print();
check_reset();
write_transaction(req.mosi,req.ss);
seq_item_port.item_done(req);
endtask

task check_reset();
if(!if1.reset)
begin
`uvm_info("Hello4","reset in  ========================================run phase", UVM_NONE);
if1.mosi<= 8'b0;
wait(if1.reset);
end
endtask

task write_transaction(bit [7:0] data, bit ss);
`uvm_info("Hello","In write perform transaction", UVM_NONE);
@(posedge if1.clk);
if1.mosi <= data;
if1.ss <=ss;
endtask

virtual function void final_phase(uvm_phase phase);
super.final_phase(phase);
`uvm_info("Hello6","final phase", UVM_NONE);
endfunction

endclass










