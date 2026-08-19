class base_report_server extends uvm_default_report_server; 

int uvm_warn_count;
int uvm_info_count;
int uvm_error_count;
int uvm_fatal_count;
protected uvm_tr_database m_message_db;
   `uvm_object_utils(base_report_server)

function new(string name = "base_report_server");
   super.new(name);
endfunction

virtual function void set_max_quit_count(int count,bit overridable=1); 
endfunction

virtual function int get_max_quit_count();
   return 0;
endfunction

virtual function int get_quit_count();
   return 0;
endfunction

virtual function void set_severity_count(uvm_severity severity, int count); 
endfunction

virtual function int get_severity_count(uvm_severity severity);
   return 0;
endfunction

virtual function void set_id_count(string id, int count);
endfunction

virtual function int get_id_count(string id);
   return 0;
endfunction

virtual function void get_id_set(output string q[$]);
endfunction

function void set_quit_cout(int quit_count);
endfunction

virtual function void set_message_database(uvm_tr_database database);
   m_message_db = database;  
endfunction: set_message_database  

virtual function uvm_tr_database get_message_database();
   return m_message_db;
endfunction: get_message_database

virtual function void process_report_message(uvm_report_message report_message);
endfunction

virtual function void execute_report_message(uvm_report_message report_message,
   string composed_message);
endfunction

virtual function string composite_report_message(uvm_report_message report_message,
         string report_object_name= ""); 
   endfunction

virtual function void report_summarize(UVM_FILE file);
   uvm_warn_count  = get_severity_count(UVM_WARNING);
   uvm_info_count  = get_severity_count(UVM_INFO); 
   uvm_error_count = get_severity_count(UVM_ERROR); 
   uvm_fatal_count = get_severity_count(UVM_FATAL);

   if((uvm_error_count !=0) || (uvm_fatal_count !=0)||(uvm_warn_count !=0)) begin
      $display("**************FAIL**************");
   end
   else begin
      $display("**************PASS***************");
   end
endfunction
endclass 
