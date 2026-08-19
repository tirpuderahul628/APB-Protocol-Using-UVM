class apb_driver extends uvm_driver #(apb_trans);

`uvm_component_utils(apb_driver) 
virtual apb_interface vif;
apb_trans tr;

function new(string name = "apb_driver", uvm_component parent);
   super.new(name,parent);
endfunction: new

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);  
endfunction: build_phase

task run_phase(uvm_phase phase);
   forever begin
      seq_item_port.get_next_item(tr);
      data_to_dut(tr);
      seq_item_port.item_done();
   end
endtask: run_phase

task data_to_dut(apb_trans tr); 
   if($test$plusargs("zerowaitstate")) zero_wait_logic();
   else with_wait_logic();
endtask


 task with_wait_logic();
     @(vif.dr_cb);
    vif.dr_cb.psel <=0; 
    vif.dr_cb.penable <=0;

     @(vif.dr_cb);
    vif.dr_cb.psel<=1; 
     vif.dr_cb.penable<=0;
      vif.dr_cb.pwrite<=tr.pwrite;
       vif.dr_cb.pwdata<=tr.pwdata;
        vif.dr_cb.paddr<=tr.paddr;
         
        @(vif.dr_cb);
        vif.dr_cb.penable <= 1; 
        tr.display("DRI");

        wait(vif.dr_cb.pready);
        @e1;
     endtask

task zero_wait_logic();
     
     @(vif.dr_cb);
    vif.dr_cb.psel <=0; 
    vif.dr_cb.penable <=0;

     @(vif.dr_cb);
    vif.dr_cb.psel<=1; 
     vif.dr_cb.penable<=0;
      vif.dr_cb.pwrite<=tr.pwrite;
       vif.dr_cb.pwdata<=tr.pwdata;
        vif.dr_cb.paddr<=tr.paddr;
         
        @(vif.dr_cb);
        vif.dr_cb.penable <= 1; 

        tr.display("DRI");
  endtask 
endclass
