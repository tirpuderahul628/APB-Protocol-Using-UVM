task start_reset_zerowait(int rstz_time);
   virtual apb_interface vif;
   $display("Entered rest task === %0t",$time);
   if(!uvm_config_db#(virtual apb_interface)::get(null,"","vif",vif))
      `uvm_fatal("TEST_FATAL","no interface access")
   vif.rst_n = 1'b0;
   `uvm_info("START_RESET",$sformatf("****Rest Applied****"),UVM_LOW);
   #(rstz_time);
   `uvm_info("END_RESET",$sformatf("****Rest Removed****"),UVM_LOW); 
   vif.rst_n = 1'b1;
$display("releasing reset task === %0t",$time);
endtask


class apb_reset_zerowait_sequence extends apb_sequence;
`uvm_object_utils(apb_reset_zerowait_sequence)
apb_trans tr;

function new(string name="apb_reset_zerowait_sequence"); 
   super.new(name);
endfunction

task body();

   `uvm_info(get_type_name(),"Starting RESET SEQUENCE",UVM_MEDIUM) 
      fork 
      begin
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      `uvm_do_with(tr,{tr.pwrite==1'b1;})
      #20;
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      `uvm_do_with(tr,{tr.pwrite==1'b0;})
      #50;
      end
      begin
       #100 start_reset(40);
       #200 start_reset(40);
       #350 start_reset(40);
      end
      join
endtask
endclass


class apb_reset_zerowait_test extends apb_base_test;
`uvm_component_utils(apb_reset_zerowait_test);
apb_reset_zerowait_sequence rstz_seq;


function new(string name = "apb_reset_zerowait_test", uvm_component parent=null);
   super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   rstz_seq = apb_reset_zerowait_sequence::type_id::create("rstz_seq");
endfunction

virtual task run_phase(uvm_phase phase);
   `uvm_info("apb_reset_zerowait_test",$sformatf("This is apb_reset_zerowait_test in run phase"),UVM_HIGH);
   phase.raise_objection(this);
   rstz_seq.start(env.m_agent.m_seqr);
   phase.drop_objection(this);
endtask: run_phase

function void end_of_elaboration();
   uvm_top.print_topology();
   uvm_report_info(get_full_name(),"END_OF_ELABORATION",UVM_LOW);
endfunction

endclass

