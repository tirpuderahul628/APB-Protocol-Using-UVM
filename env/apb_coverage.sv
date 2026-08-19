class apb_coverage extends uvm_component;

`uvm_component_utils(apb_coverage)

function new(string name = "apb_coverage",uvm_component parent= null);
   super.new(name,parent);
   apb_covergroup = new();
endfunction


covergroup apb_covergroup with function sample (

         bit [31:0] paddr,
         bit [31:0] pwdata,
         bit pwrite,
         bit psel,
         bit[31:0] prdata,
         bit pslverr,
         bit pready,
         bit penable
);

   CP1: coverpoint paddr {bins b1 = {[0:127]};bins b2 = {32'hFFFF_FFFF};}
   CP2: coverpoint pwdata{bins b3 = {[0:255]};}
   CP3: coverpoint prdata{bins b4 = {[0:255]};}
   CP4: coverpoint psel {ignore_bins b5={0}; bins b6={1};} 
   CP5: coverpoint pwrite {bins b7={0}; bins b8 = {1};}
   CP6: coverpoint pslverr {bins b9={0}; bins b10={1};}

  CP_2X_CP5: cross CP2,CP5;
  CP3_X_CP5: cross CP3,CP5;
 endgroup
 endclass
