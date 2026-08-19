# APB Protocol Verification using UVM

## Overview
UVM-based testbench for verifying the AMBA APB protocol, compiled and simulated using **Synopsys VCS**.

## Details
| Item | Details |
|------|---------|
| Protocol | APB (Advanced Peripheral Bus) |
| Methodology | UVM |
| Simulator | Synopsys VCS |
| Language | SystemVerilog |

## How to Run
```bash
vcs -sverilog -ntb_opts uvm -timescale=1ns/1ps ./src/*.sv -o simv
./simv +UVM_TESTNAME=<test_name>
```

## Test Results
**10 test cases executed — all 10 PASSED. ✅**

## Author
Rahul Tirpude