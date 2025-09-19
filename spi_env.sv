class spi_env extends uvm_env;
`uvm_component_utils(spi_env)

spi_agent agent_h;
function new( string name ="spi_env" , uvm_component parent =null);
super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
agent_h=spi_agent::type_id::create("agent_h",this);
`uvm_info("Hello1","build phase", UVM_NONE);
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
endtask

virtual function void final_phase(uvm_phase phase);
super.final_phase(phase);
`uvm_info("Hello6","final phase", UVM_NONE);
endfunction

endclass
