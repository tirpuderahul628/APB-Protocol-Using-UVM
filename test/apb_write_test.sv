class apb_write_sequence extends apb_sequence;
`uvm_object_utils(apb_write_sequence)
apb_trans tr;
apb_env env;

function new(string name="apb_write_sequence"); 
   super.new(name);
endfunction

task body();
   #30;

   repeat(10) begin
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
   end
endtask
endclass

class apb_write_test extends apb_base_test;
`uvm_component_utils(apb_write_test);
apb_write_sequence w_seq;

function new(string name = "apb_write_test", uvm_component parent=null);
   super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   w_seq = apb_write_sequence::type_id::create("w_seq");
endfunction: build_phase

virtual task run_phase(uvm_phase phase);
   `uvm_info("apb_write_test",$sformatf("This is apb_write_test in run phase"),UVM_HIGH);
   phase.raise_objection(this);
   w_seq.start(env.m_agent.m_seqr);
   phase.drop_objection(this);
endtask: run_phase

function void end_of_elaboration();
   uvm_top.print_topology();
   uvm_report_info(get_full_name(),"END_OF_ELABORATION",UVM_LOW);
endfunction
endclass

