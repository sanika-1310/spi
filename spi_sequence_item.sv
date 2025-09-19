class spi_sequence_item extends uvm_sequence_item;
//`uvm_object_utils(spi_sequence_item)

rand bit [7:0]mosi;
rand bit ss ;


`uvm_object_utils_begin(spi_sequence_item) 
`uvm_field_int(mosi, UVM_ALL_ON)
`uvm_field_int(ss, UVM_ALL_ON)
`uvm_object_utils_end

//constructor
function new (string name="spi_sequence_item");
super.new(name);
endfunction

endclass
