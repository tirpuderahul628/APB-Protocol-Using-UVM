//`ifdef APB_ENVIORNMENT_SV
//`define APB_ENVIORNMENT_SV
typedef class apb_sequencer;

class apb_env extends uvm_env;

virtual apb_interface vif; 
apb_sequencer m_seqr;
apb_agent m_agent;
apb_predictor pre;
apb_scoreboard sco;

uvm_analysis_port#(apb_trans) pre_sco;
uvm_analysis_port#(apb_trans) mon_ps;

`uvm_component_utils(apb_env)

function new (string name = "apb_env", uvm_component parent);
   super.new(name,parent);
endfunction

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   m_agent= apb_agent::type_id::create("m_agent", this);
   sco    = apb_scoreboard::type_id::create("sco",this);
   pre    = apb_predictor::type_id::create("pre",this);
   m_seqr = apb_sequencer::type_id::create("m_seqr",this);
   m_seqr.env=this;

if(!uvm_config_db#(virtual apb_interface)::get(this,"","vif",vif)) begin
`uvm_fatal(get_full_name(),{"virtual interface must be set for env:","vif"});
end
endfunction:build_phase 

function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   m_agent.mon.mon_ps.connect(pre.mon_pre.analysis_export);
   m_agent.mon.mon_ps.connect(sco.mon_sco.analysis_export);
           pre.pre_sco.connect(sco.pre_sco.analysis_export);
endfunction: connect_phase

task start_reset(int rst_time);
   virtual apb_interface vif;
   $display("Entered rest task === %0t",$time);
   if(!uvm_config_db#(virtual apb_interface)::get(null,"","vif",vif))
      `uvm_fatal("TEST_FATAL","no interface access")
   vif.rst_n = 1'b0;
   `uvm_info("START_RESET",$sformatf("****Rest Applied****"),UVM_LOW);
   #(rst_time);
   vif.rst_n = 1'b1;
   `uvm_info("END_RESET",$sformatf("****Rest Removed****"),UVM_LOW); 
$display("releasing reset task === %0t",$time);
endtask
endclass
