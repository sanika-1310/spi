class spi_sequence extends uvm_sequence #(spi_sequence_item);
`uvm_object_utils(spi_sequence)

function new (string name ="spi_sequence");
super.new(name);
endfunction

task body();
req = spi_sequence_item::type_id::create("req");
`uvm_info("hii","before start item", UVM_NONE)
start_item(req);
if(!req.randomize())
begin
`uvm_fatal("Fatal error","RF")
end
else begin
req.print();
end
`uvm_info("Hi1","Start of the sequence",UVM_NONE);
finish_item(req);
`uvm_info("Hi2", "End of the sequence",UVM_NONE);

endtask
endclass

