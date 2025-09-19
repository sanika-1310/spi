class spi_agent extends uvm_agent;
`uvm_component_utils(spi_agent)

spi_sequencer sequencer_h;
spi_driver driver_h;
function new (string name ="spi_agent", uvm_component parent=null);
super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
sequencer_h=spi_sequencer::type_id::create("sequencer_h",this);
driver_h=spi_driver::type_id::create("driver_h",this);
`uvm_info("Hello1","Build phase",UVM_NONE);
endfunction

virtual function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
driver_h.seq_item_port.connect(sequencer_h.seq_item_export);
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
endtask

virtual function void final_phase(uvm_phase phase);
super.final_phase(phase);
`uvm_info("Hello6","final phase", UVM_NONE);
endfunction

endclass
