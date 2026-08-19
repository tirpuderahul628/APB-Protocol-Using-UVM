RTL=../rtl/apb_slave_design.sv
WORK= work #library name
TEST=..test/apb_base_test.sv
INF=../env/apb_interface.sv
PKG=../test/apb_pkg.sv
TOP=../top/apb_top.sv
INC=+incdir+../test/ +incdir+../env/ +incdir+../top/
UVM_INC= +incdir+/home/tools/synopsys/vcs/U-2023.03/vcfca/aarch64/vcst/lib/etc/uvm-1.2/ +define+UVM_NO_DPI /home/tools/synopsys/vcs/U-2023.03/vcfca/aarch64/vcst/lib/etc/uvm-1.2/uvm_pkg.sv

COM=vcs -full64 -sverilog -debug_access+all +v2k -kdb -lca +define+FSDB +vcs+flush+all -ntb_opts uvm-1.2 ${RTL} ${INF} ${PKG} ${TOP} ${INC} 
compile:
			${COM}
RUN=vcs -R -full64 -sverilog -kdb +v2k -debug_access+all -ntb_opts uvm-1.2 +ntb_random_seed_automatic -override_timescale=1ps/1ps ${RTL} ${INF} ${PKG} ${TOP} ${INC}

COVERAGE= -cm line+cond+fsm+tgl+branch+assert
cover:
	${COVERAGE} 

run: 
	${RUN} -o $(SIMV)

tc1:
	./simv +UVM_TESTNAME=$(TEST1) -kdb +fsdbfile+$(TEST1).fsdb $(cover) -cm_dir $(TEST1)_coverage.vdb -l $(TEST1).log; urg -dir $(TEST1)_coverage.vdb -report $(TEST1)_report

tc2:
	./simv +UVM_TESTNAME=$(TEST2) -kdb +fsdbfile+$(TEST2).fsdb $(cover) -cm_dir $(TEST2)_coverage.vdb -l $(TEST2).log; urg -dir $(TEST2)_coverage.vdb -report $(TEST2)_report

tc3:
	./simv +UVM_TESTNAME=$(TEST3) -kdb +fsdbfile+$(TEST3).fsdb $(cover) -cm_dir $(TEST3)_coverage.vdb -l $(TEST3).log; urg -dir $(TEST3)_coverage.vdb -report $(TEST3)_report

tc4:
	./simv +UVM_TESTNAME=$(TEST4) -kdb +fsdbfile+$(TEST4).fsdb $(cover) -cm_dir $(TEST4)_coverage.vdb -l $(TEST4).log; urg -dir $(TEST4)_coverage.vdb -report $(TEST4)_report

tc5:
	./simv +UVM_TESTNAME=$(TEST5) -kdb +fsdbfile+$(TEST5).fsdb $(cover) -cm_dir $(TEST5)_coverage.vdb -l $(TEST5).log; urg -dir $(TEST5)_coverage.vdb -report $(TEST5)_report

tc6:
	./simv +UVM_TESTNAME=$(TEST6) -kdb +fsdbfile+$(TEST6).fsdb $(cover) -cm_dir $(TEST6)_coverage.vdb +$(TEST6) +zerowaitstate -l $(TEST6).log; urg -dir $(TEST6)_coverage.vdb -report $(TEST6)_report

tc7:
	./simv +UVM_TESTNAME=$(TEST7) -kdb +fsdbfile+$(TEST7).fsdb $(cover) -cm_dir $(TEST7)_coverage.vdb +$(TEST7) +zerowaitstate -l $(TEST7).log; urg -dir $(TEST7)_coverage.vdb -report $(TEST7)_report

tc8:
	./simv +UVM_TESTNAME=$(TEST8) -kdb +fsdbfile+$(TEST8).fsdb $(cover) -cm_dir $(TEST8)_coverage.vdb +$(TEST8) +zerowaitstate -l $(TEST8).log; urg -dir $(TEST8)_coverage.vdb -report $(TEST8)_report
tc9:
	./simv +UVM_TESTNAME=$(TEST9) -kdb +fsdbfile+$(TEST9).fsdb $(cover) -cm_dir $(TEST9)_coverage.vdb +$(TEST9) +zerowaitstate -l $(TEST9).log; urg -dir $(TEST9)_coverage.vdb -report $(TEST9)_report

tc10:
	./simv +UVM_TESTNAME=$(TEST10) -kdb +fsdbfile+$(TEST10).fsdb $(cover) -cm_dir $(TEST10)_coverage.vdb +$(TEST10) +zerowaitstate -l $(TEST10).log; urg -dir $(TEST10)_coverage.vdb -report $(TEST10)_report


TEST1=apb_write_read_test
TEST2=apb_write_test
TEST3=apb_read_test
TEST4=apb_reset_test
TEST5=apb_slverr_test
TEST6=apb_write_read_zerowait_test
TEST7=apb_write_zerowait_test
TEST8=apb_read_zerowait_test
TEST9=apb_reset_zerowait_test
TEST10=apb_slverr_zerowait_test

tc: tc1 tc2 tc3 tc4 tc5 tc6 tc7 tc8 tc9 tc10

merge:
	urg -dir $(TEST1)_coverage.vdb $(TEST2)_coverage.vdb $(TEST3)_coverage.vdb $(TEST4)_coverage.vdb $(TEST5)_coverage.vdb $(TEST6)_coverage.vdb $(TEST7)_coverage.vdb $(TEST8)_coverage.vdb $(TEST9)_coverage.vdb $(TEST10)_coverage.vdb -format both -report merged_report

report:
	firefox merged_report/dashboard.html&

regression: tc merge report

final: merge report

clean:
	rm -rf csrc simv.daidir ucli.key simv *.vpd *.vcd *.log *.dump *.vdb *_report *_test nova* v* inter* DVE* simv* *.fsdb
