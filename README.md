# APB Protocol Verification (UVM)

A UVM-based testbench to verify the AMBA APB protocol using **Synopsys VCS**.

---

## 🧪 Test Suite Results

All 10 test cases passed with **0 UVM Errors**[cite: 1]:

| Test Case | Description | Wait State | Status |
| :--- | :--- | :---: | :---: |
| `apb_write_test.sv` | Single & burst write transactions[cite: 1] | Standard[cite: 1] | **PASSED**[cite: 1] |
| `apb_read_test.sv` | Single & burst read transactions[cite: 1] | Standard[cite: 1] | **PASSED**[cite: 1] |
| `apb_write_read_test.sv` | Back-to-back write and read data check[cite: 1] | Standard[cite: 1] | **PASSED**[cite: 1] |
| `apb_reset_test.sv` | Reset assertion during active phases[cite: 1] | Standard[cite: 1] | **PASSED**[cite: 1] |
| `apb_slverr_test.sv` | Error response check (`PSLVERR`)[cite: 1] | Standard[cite: 1] | **PASSED**[cite: 1] |
| `apb_write_zerowait_test.sv` | Write transactions with zero wait-states[cite: 1] | Zero Wait[cite: 1] | **PASSED**[cite: 1] |
| `apb_read_zerowait_test.sv` | Read transactions with zero wait-states[cite: 1] | Zero Wait[cite: 1] | **PASSED**[cite: 1] |
| `apb_write_read_zerowait_test.sv` | Write-read sequences under zero-wait[cite: 1] | Zero Wait[cite: 1] | **PASSED**[cite: 1] |
| `apb_reset_zerowait_test.sv` | Reset behavior during zero-wait bursts[cite: 1] | Zero Wait[cite: 1] | **PASSED**[cite: 1] |
| `apb_slverr_zerowait_test.sv` | `PSLVERR` response with zero wait-states[cite: 1] | Zero Wait[cite: 1] | **PASSED**[cite: 1] |

---

## 📁 Repository Structure

```plaintext
APB-Protocol-Using-UVM/
├── env/    # UVM environment, agent, driver, monitor, sequencer, scoreboard
├── rtl/    # APB DUT / RTL source files
├── sim/    # VCS simulation scripts, Makefiles, and logs
├── test/   # UVM test cases (standard & zero-wait tests)
└── top/    # Top module, interfaces, and testbench top
