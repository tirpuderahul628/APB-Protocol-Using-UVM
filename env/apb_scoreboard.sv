class apb_scoreboard extends uvm_scoreboard;

`uvm_component_utils(apb_scoreboard)

apb_trans mon2sco;
apb_trans pre2sco;
apb_predictor m_pre;
apb_coverage m_cov; 

uvm_tlm_analysis_fifo#(apb_trans)mon_sco;
uvm_tlm_analysis_fifo#(apb_trans)pre_sco;
virtual apb_interface vif; 
function new(string name="apb_scoreboard", uvm_component parent=null);
   super.new(name,parent);
   mon_sco=new("mon_sco",this);
   pre_sco=new("pre_sco",this);  
endfunction:new

virtual function void build_phase(uvm_phase phase); 
   super.build_phase(phase);
   m_cov = apb_coverage::type_id::create("m_cov",this); 
   mon2sco = apb_trans::type_id::create("mon2sco",this);
   pre2sco = apb_trans::type_id::create("pre2sco",this);
endfunction: build_phase 

virtual task run_phase(uvm_phase phase);
   super.run_phase(phase);
   forever begin
      run();
   end
endtask

task run();
   mon_sco.get(mon2sco);
   pre_sco.get(pre2sco); 
   compare_data();
   m_cov.apb_covergroup.sample(pre2sco.paddr,pre2sco.pwdata,pre2sco.pwrite,
      pre2sco.psel, pre2sco.penable,pre2sco.prdata,pre2sco.pready,pre2sco.pslverr);
endtask: run

task compare_data();
      if(pre2sco.pwrite==1'b0) begin
         if(mon2sco.prdata==pre2sco.prdata) 
            $display("[SCO] TIME = %0t, PASS= PRDATA %0h=%0h",$time,mon2sco.prdata,pre2sco.prdata);
      else 
         $display("[SCO] TIME = %0t, FAIL=PRDATA%0h=%0h",$time,mon2sco.prdata,pre2sco.prdata);
end
endtask
endclass
