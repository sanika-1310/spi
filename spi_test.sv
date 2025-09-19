class spi_test extends uvm_test;
`uvm_component_utils(spi_test)
spi_env env_h;
spi_sequence seq_h;
function new( string name ="spi_test" , uvm_component parent =null);
super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
env_h=spi_env::type_id::create("env.h",this);
`uvm_info("Hello1","build phase", UVM_NONE);
endfunction

virtual function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
`uvm_info("Hello2","connect phase",UVM_NONE);
endfunction

virtual function void end_of_elaboration_phase(uvm_phase phase);
super.end_of_elaboration_phase(phase);
uvm_top.print_topology();
`uvm_info("Hello3"," End of Elaboration phase",UVM_NONE);
endfunction

virtual function void start_of_simulation_phase(uvm_phase phase);
super.start_of_simulation_phase(phase);
`uvm_info("Hello4","start of simulation phase",UVM_NONE);
endfunction

task run_phase(uvm_phase phase);
seq_h=spi_sequence::type_id::create("seq_h",this);
phase.raise_objection(this);
super.run_phase(phase);
seq_h.start(env_h.agent_h.sequencer_h);
#20
`uvm_info("hello5","run phase", UVM_NONE);
phase.drop_objection(this);
endtask

virtual function void final_phase(uvm_phase phase);
super.final_phase(phase);
`uvm_info("Hello6","final phase", UVM_NONE);
endfunction

endclass
