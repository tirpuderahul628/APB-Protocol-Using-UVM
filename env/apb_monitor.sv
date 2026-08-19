class apb_monitor extends uvm_monitor;
`uvm_component_utils(apb_monitor) 
virtual apb_interface vif; 
uvm_analysis_port#(apb_trans)mon_ps; 
apb_trans tr;

function new(string name = "apb_monitor",  uvm_component  parent= null);
   super.new(name,parent);
   mon_ps=new("mon_ps",this);
endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);                        
   tr= apb_trans::type_id::create("tr");
   if(!uvm_config_db#(virtual apb_interface)::get(this,"","vif",vif)) begin 
     `uvm_fatal("NOVIF","virtual interface not found")
   end
endfunction

task with_wait_logic();
   @(vif.mo_cb)begin
      if((vif.mo_cb.psel)&&(!vif.mo_cb.penable))begin
         @(vif.mo_cb);
         if(vif.mo_cb.psel && vif.mo_cb.penable)begin
            wait(vif.mo_cb.pready);
            tr.pwdata = vif.pwdata;
            tr.paddr = vif.paddr;
            tr.pwrite = vif.pwrite;
            tr.psel = vif.psel;
            tr.penable = vif.penable;
            tr.pready = vif.pready;
            tr.prdata = vif.prdata;
            tr.pslverr = vif.pslverr;
            tr.display("MON");
            mon_ps.write(tr); 
            ->e1;
         end
      end
end 
endtask


task zero_wait_logic();
   @(vif.mo_cb)begin
      if((vif.mo_cb.psel)&&(!vif.mo_cb.penable))begin
         @(vif.mo_cb);
         if(vif.mo_cb.psel && vif.mo_cb.penable)begin
            tr.pwdata = vif.pwdata;
            tr.paddr = vif.paddr;
            tr.pwrite = vif.pwrite;
            tr.psel = vif.psel;
            tr.penable = vif.penable;
            tr.pready = vif.pready;
            tr.prdata = vif.prdata;
            tr.pslverr = vif.pslverr;
            tr.display("MON");
            mon_ps.write(tr); 
         end
      end
end  
endtask

task run();
   if($test$plusargs("zerowaitstate")) zero_wait_logic;
   else with_wait_logic();
endtask

virtual task run_phase(uvm_phase phase);
   super.run_phase(phase);
   forever begin
      run();
   end
endtask
endclass 
