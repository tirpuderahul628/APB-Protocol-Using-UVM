import uvm_pkg::*; 
   `include "uvm_macros.svh"
   import apb_pkg::*;
module apb_top();
   apb_interface vif();
   apb_slave DUT(.dif(vif));
   bit pclk, rst_n;
   
   initial begin
      vif.pclk =0;
      vif.rst_n=0;
      @(posedge vif.pclk)
      @(posedge vif.pclk)
      @(posedge vif.pclk)
      @(posedge vif.pclk)
      @(posedge vif.pclk)
      vif.rst_n =1;
   end 
   
   always #5 vif.pclk= ~vif.pclk;

   initial begin
      uvm_config_db#(virtual apb_interface)::set(null,"*","vif",vif);
      uvm_top.set_report_verbosity_level(UVM_HIGH);
      run_test();
   end

  initial begin 
      $fsdbDumpfile("wave.fsdb");
      $fsdbDumpvars(0,vif);
      $fsdbDumpvars(0,apb_top);
      $fsdbDumpvars("+struct");
      $fsdbDumpvars("+mda");
      $fsdbDumpvars("+all");
      $fsdbDumpon;
   end
   
endmodule: apb_top

