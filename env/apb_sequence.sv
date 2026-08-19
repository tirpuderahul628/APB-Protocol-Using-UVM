class apb_sequence extends uvm_sequence;

`uvm_object_utils(apb_sequence)

function new(string name = "apb_sequnce");
   super.new(name);
endfunction

virtual task body();
endtask
endclass
