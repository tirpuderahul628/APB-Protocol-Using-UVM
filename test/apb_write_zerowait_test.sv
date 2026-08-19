class apb_write_zerowait_sequence extends apb_sequence;
`uvm_object_utils(apb_write_zerowait_sequence)

apb_trans tr;
apb_env env;

function new(string name="apb_write_zerowait_sequence"); 
   super.new(name);
endfunction

task body();
   #30;

   `uvm_info(get_type_name(),"Running WRITE ZERO WAIT sequence",UVM_MEDIUM)

   repeat(10) begin
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
   end
endtask
endclass

class apb_write_zerowait_test extends apb_base_test;
`uvm_component_utils(apb_write_zerowait_test);
apb_write_zerowait_sequence wz_seq;

function new(string name = "apb_write_zerowait_test", uvm_component parent=null);
   super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   wz_seq = apb_write_zerowait_sequence::type_id::create("wz_seq");
endfunction: build_phase

virtual task run_phase(uvm_phase phase);
   `uvm_info("apb_write_zerowait_test",$sformatf("This is apb_write_zerowait_test in run phase"),UVM_HIGH);
   phase.raise_objection(this);
   wz_seq.start(env.m_agent.m_seqr);
   phase.drop_objection(this);
endtask: run_phase

function void end_of_elaboration();
   uvm_top.print_topology();
   uvm_report_info(get_full_name(),"END_OF_ELABORATION",UVM_LOW);
endfunction
endclass


