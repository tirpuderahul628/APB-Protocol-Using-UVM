class apb_write_read_zerowait_sequence extends apb_sequence;
  `uvm_object_utils(apb_write_read_zerowait_sequence)
  apb_trans tr;
  apb_env env;

  bit [31:0] addr_list[] = '{32'hfa, 32'hfb, 32'hfc, 32'hfd, 32'hfe, 32'hff, 32'haa, 32'hab, 32'hac, 32'had};

  function new(string name = "apb_write_read_zerowait_sequence");
    super.new(name);
  endfunction : new

  task body();
    foreach (addr_list[i]) begin    // Write to all addresses
      `uvm_do_with(tr, {tr.pwrite == 1'b1; tr.paddr == addr_list[i];})
    end

    foreach (addr_list[i]) begin    // Read from all addresses
      `uvm_do_with(tr, {tr.pwrite == 1'b0; tr.pwdata == 0; tr.paddr == addr_list[i];})
    end
  endtask
endclass

/*class apb_write_read_zerowait_sequence extends apb_sequence;  

`uvm_object_utils(apb_write_read_zerowait_sequence)
apb_trans tr;
apb_env env;

function new(string name = "apb_write_read_zerowait_sequence");
   super.new(name);
endfunction: new  

task body();

   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hfa;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hfb;}) //writeS
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hfc;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hfd;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hfe;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hff;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'haa;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hab;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'hac;}) //write
   `uvm_do_with(tr,{tr.pwrite==1'b1; tr.paddr==32'had;}) //write
   
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hfa;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hfb;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hfc;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hfd;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hfe;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hff;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'haa;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hab;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'hac;}) //read
   `uvm_do_with(tr,{tr.pwrite==1'b0; tr.pwdata==0; tr.paddr==32'had;}) //read
endtask
endclass*/

class apb_write_read_zerowait_test extends apb_base_test;

`uvm_component_utils(apb_write_read_zerowait_test)
apb_write_read_zerowait_sequence wrz_seq;

function new(string name="apb_write_read_zerowait_test",uvm_component parent=null);
   super.new(name,parent);
endfunction:new

virtual function void build_phase( uvm_phase phase);
   super.build_phase(phase);
   wrz_seq = apb_write_read_zerowait_sequence::type_id::create("wrz_seq");
endfunction: build_phase

virtual task run_phase(uvm_phase phase);
   `uvm_info("apb_write_read_zerowait_test",$sformatf("This is a apb_write_read_zerowait_test in RUN PHASE"),UVM_HIGH);
   phase.raise_objection(this);
   wrz_seq.start(env.m_agent.m_seqr);
   phase.drop_objection(this);
endtask: run_phase

function void end_of_elaboration();
   uvm_top.print_topology(uvm_default_table_printer);
   uvm_report_info(get_full_name(),"End of elaboration",UVM_LOW);
endfunction
endclass



