class apb_agent extends uvm_agent; 

`uvm_component_utils(apb_agent)

virtual apb_interface vif;
apb_driver drv;
apb_sequencer m_seqr;
apb_monitor mon;

function new (string name = "apb_agent", uvm_component  parent=null);
   super.new(name,parent);
endfunction: new

virtual function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   if(!uvm_config_db#(virtual apb_interface)::get(this,"","vif",vif)) begin
      `uvm_fatal(get_full_name(),{"virtual interface must be set for: ",".vif"});
   end

   drv=apb_driver::type_id::create("drv",this);
   m_seqr=apb_sequencer::type_id::create("m_seqr",this);
   mon=apb_monitor::type_id::create("mon",this);
endfunction: build_phase

function void connect_phase(uvm_phase phase);
   super.connect_phase(phase);
   drv.seq_item_port.connect(m_seqr.seq_item_export);
   drv.vif=vif;
   mon.vif=vif;
endfunction
endclass
