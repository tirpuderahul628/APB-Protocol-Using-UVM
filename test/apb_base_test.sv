class apb_base_test extends uvm_test;
`uvm_component_utils(apb_base_test)

   apb_env env; 
   apb_agent m_agent;
   apb_sequence m_seq;
   

   function new(string name= "apb_base_test", uvm_component parent = null);
      super.new(name,parent);
   endfunction: new 

   virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      
      m_seq = apb_sequence::type_id::create("m_seq",this);
      env = apb_env::type_id::create("env",this);
         endfunction

   function void end_of_elaboration();
      uvm_top.print_topology;
      uvm_report_info(get_full_name(),"End_of_elaboration",UVM_LOW);
   endfunction

   virtual task run_phase(uvm_phase phase);
      super.run_phase(phase);
   endtask
endclass

