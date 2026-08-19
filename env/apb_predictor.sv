class apb_predictor extends uvm_component;

`uvm_component_utils(apb_predictor)
apb_trans mppkt;
apb_trans pspkt;

uvm_analysis_port#(apb_trans)pre_sco;
uvm_tlm_analysis_fifo#(apb_trans)mon_pre;

virtual apb_interface vif;

bit [31:0] mem [256];

function new(string name = "apb_predictor", uvm_component parent);
   super.new(name,parent);
   mon_pre = new("mon_pre",this);
   pre_sco = new("pre_sco",this);
endfunction:new   

virtual function void build_phase (uvm_phase phase);
super.build_phase(phase);
mppkt=apb_trans::type_id::create("mppkt",this);
pspkt=apb_trans::type_id::create("pspkt",this);
if(!uvm_config_db#(virtual apb_interface)::get(this,"","vif",vif)) begin
   `uvm_fatal("NOVIF","virtual interface not found")
end
endfunction:build_phase

task predictor();
   if (vif.rst_n == 1'b0) begin
      $display("REST=%0d",vif.rst_n);
      for(int i=0; i<256; i++)begin mem[i] = i; end
         pspkt.prdata=0;
         pspkt.pslverr=0;
         pspkt.pready=1;
         
         #10;
         end 
   else begin
      if (mppkt.pslverr) begin
         pspkt.pslverr=mppkt.pslverr;
         pspkt.prdata=mppkt.prdata;
         pspkt.pready=mppkt.pready;
         pspkt.paddr=mppkt.paddr;
         pspkt.psel=mppkt.psel;
         pspkt.pwrite=mppkt.pwrite;
      //   $display("[SLV ERROR] INVALID ADDRESS LOCATION IS %0d",mppkt.paddr);
      end

      else begin
         if(mppkt.pwrite) begin
            mem[mppkt.paddr]=mppkt.pwdata;
            pspkt.paddr=mppkt.paddr;
            pspkt.pwdata=mppkt.pwdata;
            pspkt.prdata=mppkt.prdata;
            pspkt.pslverr=mppkt.pslverr;
            pspkt.pready=mppkt.pready;
            pspkt.psel=mppkt.psel;
            pspkt.pwrite=mppkt.pwrite;
         end

         else begin
            pspkt.paddr=mppkt.paddr;
            pspkt.pwdata=0;
            pspkt.prdata=mppkt.prdata;
            pspkt.pslverr=mppkt.pslverr;
            pspkt.pready=mppkt.pready;
            pspkt.psel=mppkt.psel;
            pspkt.pwrite=mppkt.pwrite;
            pspkt.prdata=mem[mppkt.paddr];
         end
      end
pre_sco.write(pspkt);
      pspkt.display("PRE");
   end
endtask

virtual task  run_phase(uvm_phase phase); 
   forever begin
      run();
   end
endtask

task run();
   mon_pre.get(mppkt);
   predictor();
   pspkt.display("PRE");
endtask:run
endclass
