class apb_read_zerowait_sequence_test extends apb_sequence;
`uvm_object_utils(apb_read_zerowait_sequence_test)
apb_trans tr;


function new(string name="apb_read_zerowait_sequence_test"); 
   super.new(name);
endfunction

task body();
   `uvm_info(get_type_name(),"Starting READ ZERO WAIT SEQUENCE",UVM_MEDIUM) 
   repeat(10) begin

      `uvm_do_with(tr,{tr.pwrite==1'b0;})
   
   end
endtask
endclass

class apb_read_zerowait_test extends apb_base_test;
`uvm_component_utils(apb_read_zerowait_test);
apb_read_zerowait_sequence_test rdz_seq;

function new(string name = "apb_read_zerowait_test", uvm_component parent=null);
   super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   rdz_seq = apb_read_zerowait_sequence_test::type_id::create("rdz_seq");
endfunction: build_phase

virtual task run_phase(uvm_phase phase);
   `uvm_info("apb_read_zerowait_test",$sformatf("This is apb_read_zerowait_test in run phase"),UVM_HIGH);
   phase.raise_objection(this);
   rdz_seq.start(env.m_agent.m_seqr);
   phase.drop_objection(this);
endtask: run_phase

function void end_of_elaboration();
   uvm_top.print_topology();
   uvm_report_info(get_full_name(),"END_OF_ELABORATION",UVM_LOW);
endfunction

endclass

