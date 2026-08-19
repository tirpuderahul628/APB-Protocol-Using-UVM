class apb_slverr_zerowait_sequence extends apb_sequence;
   `uvm_object_utils(apb_slverr_zerowait_sequence)
    apb_trans tr;

   function new(string name="apb_slverr_zerowait_sequence");
      super.new(name);
   endfunction

   task body();
      `uvm_info(get_type_name(),"Starting SLVERR ZEROWAIT SEQUENCE",UVM_MEDIUM)
      
      repeat(10) begin
      
         `uvm_do_with(tr,{tr.paddr=={32{1'b1}};});
       #30;
       end
      endtask
endclass

class apb_slverr_zerowait_test extends apb_base_test;
   `uvm_component_utils(apb_slverr_zerowait_test)
   apb_slverr_zerowait_sequence slvz_seq;

   function new(string name="apb_slverr_zerowait_test",uvm_component parent=null);
      super.new(name,parent);
      endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   slvz_seq = apb_slverr_zerowait_sequence::type_id::create("slvz_seq");
endfunction

virtual task run_phase(uvm_phase phase);
   `uvm_info(get_type_name(),"Running SLVERR TEST",UVM_HIGH)
   phase.raise_objection(this);
   slvz_seq.start(env.m_agent.m_seqr);
   phase.drop_objection(this);
   endtask

   function void end_of_elaboration();
   uvm_top.print_topology();
   uvm_report_info(get_full_name(),"END_OF_ELABORATION",UVM_LOW);
   endfunction
endclass

