# SWYNEX Digital Controller --- Task 4: Document Timing and Results

## 1. Project overview

Task 4 documents behavioral simulation waveforms, simulation timing
assumptions, and validation results for the SWYNEX digital controller.
The work uses the supplied synthetic practice data and the preceding
task's Verilog design.

## 2. Objective

-   Document the simulation waveform and observed output behavior.
-   Record the testbench time scale and input-vector schedule.
-   Present at least three validation cases with expected result,
    observed result, and evidence.
-   State assumptions and limitations clearly.
-   Provide enough information for a reviewer to reproduce the
    behavioral simulation.

## 3. Design under test

The combinational controller has four 1-bit inputs (`reset`, `enable`,
`input_a`, `input_b`) and one 1-bit output (`output_y`).

``` verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

For valid binary inputs, the output is HIGH only when reset is 0 and
enable, input_a, and input_b are all 1. The supplied practice dataset
contains 16 records; only T08 has expected output 1.

## 4. Tools and setup

-   Verilog HDL
-   AMD Vivado 2025.2
-   Behavioral RTL simulation
-   Spreadsheet software for validation records

The previously shared Vivado run used the existing Task 2 project/source
path. Task 4 organizes and documents the reused evidence; it does not
claim that a separate Task 4 Vivado project or fresh simulation run was
performed.

## 5. Timing assumptions and results

  --------------------------------------------------------------------------
  Parameter                                    Value Explanation
  --------------------- ---------------------------- -----------------------
  Timescale unit                                1 ns Declared by
                                                     `timescale 1ns / 1ps`

  Time precision                                1 ps Declared by
                                                     `timescale 1ns / 1ps`

  Normal vector                                10 ns Testbench waits `#10`
  interval                                           after applying each
                                                     vector

  Normal input                                    16 Four 1-bit inputs give
  combinations                                       2\^4 combinations

  Normal sequence                             160 ns 16 × 10 ns
  duration                                           

  T02 additional wait                          10 ns One additional `#10`
                                                     for unknown-input check

  T03 additional wait                           0 ns Testbench range check
                                                     has no added delay

  Observed simulation                         170 ns From the previously
  stop time                                          shared Vivado waveform
  --------------------------------------------------------------------------

These values describe the simulation schedule, not physical circuit
delays. No gate propagation delay, setup/hold time, FPGA timing slack,
or physical timing signoff is claimed.

## 6. Validation cases

  -----------------------------------------------------------------------
  Test              Expected result   Observed result   Evidence
  ----------------- ----------------- ----------------- -----------------
  T01 -- Normal     Expected output   16 matched; 16    Vivado waveform
  input             matches all 16    PASS and 0 FAIL   and Tcl Console
  combinations      truth-table                         screenshots
                    results; only T08                   
                    = 1                                 

  T02 -- Unknown    `output_y = X`    Output observed   Vivado waveform
  input             under the         as X; T02 PASS    and Tcl Console
  (`input_a = X`)   selected input                      screenshots
                    conditions                          

  T03 -- Constraint Separate          Invalid value 2   Tcl Console
  violation         testbench range   detected; T03     screenshot
                    check detects     PASS              
                    decimal value 2                     
                    as greater than 1                   
  -----------------------------------------------------------------------

The 16 PASS and 0 FAIL count applies only to T01. T02 and T03 are
separate checks.

## 7. Important assumptions and limitations

-   The supplied practice data is synthetic.
-   The testbench applies the 16 combinations in a loop and calculates
    expected values from the truth-table condition. It does not read the
    CSV file directly at runtime.
-   T02 demonstrates Verilog unknown-value propagation. It does not
    prove detection of a physically disconnected input.
-   T03 checks a separate 2-bit testbench variable. The DUT input is 1
    bit and cannot represent decimal 2; this is not hardware-level input
    rejection.
-   The results are based on a previously shared Vivado run using the
    Task 2 source path. They are reused as baseline evidence for Task 4.
-   No FPGA hardware testing or physical timing signoff is claimed.

## 8. Deliverables

``` text
Task_04_Document_Timing_Results/
├── 01_Input_Data/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
├── 02_Simulation_Analysis/
│   └── 03_Simulation_Waveform.png
├── 03_Validation/
│   ├── Task_04_Timing_and_Validation_Results.xlsx
│   └── Evidence/
│       └── 04_Tcl_Console_Results.png
└── 04_Documentation/
    ├── Task_04_Simulation_Report.docx
    └── README.md
```

Adjust the screenshot paths if your actual evidence files are stored
elsewhere. Include only genuine screenshots captured from Vivado.

## 9. Reproducing the simulation

1.  Open the Vivado project containing `digital_controller.v` and
    `digital_controller_tb.v`.
2.  Set `digital_controller_tb` as the simulation top.
3.  Run **Run Behavioral Simulation**.
4.  Inspect the waveform and Tcl Console.
5.  Compare the observed results with
    `Task_04_Timing_and_Validation_Results.xlsx`.
6.  Retain the original supplied CSV files and document any changes to
    working copies.

## 10. Conclusion

The documented behavioral simulation showed 16 matching normal binary
test cases, with 16 PASS and 0 FAIL. The separate unknown-input
propagation and testbench-side constraint checks also reported PASS. The
timing section records simulation scheduling assumptions only and does
not claim physical timing signoff.
