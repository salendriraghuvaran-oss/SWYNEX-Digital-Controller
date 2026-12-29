# SWYNEX Digital Controller --- Task 3: Simulate Testbench

## 1. Project overview

This task verifies the SWYNEX practice digital controller by running a
Verilog testbench in AMD Vivado 2025.2 and comparing the observed DUT
output with expected results.

The supplied practice input is synthetic. Its fields are `case_id`,
`reset`, `enable`, `input_a`, `input_b`, and `expected_output`.

## 2. Objective

-   Simulate the digital controller testbench.
-   Check all 16 combinations of the four 1-bit inputs.
-   Compare expected and observed outputs.
-   Demonstrate the requested unknown-input and constraint-check cases.
-   Record results and retain simulation evidence.

## 3. Design under test

The controller has four 1-bit inputs (`reset`, `enable`, `input_a`,
`input_b`) and one 1-bit output (`output_y`).

Boolean expression:

``` verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

For valid binary inputs, the output is HIGH only when reset is 0 and
enable, input_a, and input_b are all 1.

## 4. Tools

-   Verilog HDL
-   AMD Vivado 2025.2
-   Behavioral simulation
-   Spreadsheet software for validation records

## 5. Testbench method

The testbench applies the 16 possible combinations of the four input
bits. It derives the expected result from the truth table and compares
it with the observed `output_y` using the Verilog case-equality operator
(`===`).

A normal test is counted as PASS when the observed value matches the
expected value. PASS means a match; it does not mean that the output
must be logic 1.

### Additional checks

-   **T02 --- Unknown input propagation:** `input_a` is set to `X` while
    the other inputs are set so that the unknown value propagates to
    `output_y`. This demonstrates four-state simulation behavior; it
    does not prove detection of a physically disconnected input.
-   **T03 --- Constraint check:** A separate 2-bit testbench variable is
    assigned `2'b10` (decimal 2) and checked against the permitted 1-bit
    value range 0--1. This is a testbench-side range check, not
    invalid-input rejection implemented in the DUT.

## 6. Recorded simulation results

  Check                                   Recorded result
  --------------------------------------- -----------------
  Normal binary combinations              16 tested
  Normal cases passed                     16
  Normal cases failed                     0
  T02 unknown propagation                 PASS
  T03 testbench range check               PASS
  Simulation duration shown in waveform   170 ns

The normal-case PASS/FAIL counters cover the 16 binary combinations. T02
and T03 are reported separately.

## 7. Input data and reproducibility

The original supplied files are retained in `01_Input_Data/`:

-   `practice-data (3).csv`
-   `data-dictionary (3).csv`
-   `validation-template (3).csv`

The practice data contains the 16 input records and their expected
outputs. The simulation testbench currently generates the same 16 binary
input combinations using a loop and derives expected outputs from the
truth table; it does **not** read the CSV file directly at runtime. The
CSV is retained as the supplied reference input and the validation
workbook records the results. Do not describe this as automated CSV
import.

To reproduce the simulation, open the Vivado project containing
`digital_controller.v` and `digital_controller_tb.v`, set
`digital_controller_tb` as the simulation top, and run **Run Behavioral
Simulation**. In the workflow used for this submission, Vivado ran the
source files from the existing Task 2 project folder; Task 3 results and
documentation are organized separately.

## 8. Deliverables and folder structure

``` text
Task_03_Simulate_Testbench/
├── 01_Input_Data/
│   ├── practice-data (3).csv
│   ├── data-dictionary (3).csv
│   └── validation-template (3).csv
├── 02_Verilog_Design/
│   ├── digital_controller.v
│   └── digital_controller_tb.v
├── 03_Simulation/
│   ├── Task_03_Validation_Results.xlsx
│   ├── Task_03_Verification_Summary.docx
│   └── Evidence/
│       ├── 03_Simulation_Waveform.png
│       └── 04_Tcl_Console_Results.png
└── 04_Documentation/
    └── README.md
```

Adjust filenames in the folder tree if your saved filenames differ.
Include the two evidence screenshots only after saving the actual Vivado
waveform and Tcl Console captures.

## 9. Limitations

-   The testbench uses a loop and truth-table reference; it does not
    load the CSV file directly.
-   T02 demonstrates unknown (`X`) propagation in simulation, not
    physical missing-wire detection.
-   T03 checks a separate testbench variable and does not demonstrate
    hardware-level rejection.
-   The reported results are from behavioral simulation. No FPGA board
    implementation or hardware test is claimed.

## 10. Conclusion

The recorded behavioral simulation verified all 16 valid binary input
combinations, with 16 normal-case PASS results and 0 normal-case FAIL
results. The separate T02 and T03 checks also produced PASS messages.
The waveform, console capture, validation workbook, and verification
summary provide supporting evidence for the task.
