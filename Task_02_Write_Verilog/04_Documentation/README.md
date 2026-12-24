# SWYNEX Digital Controller --- Task 2

## 1. Project Overview

This task describes and verifies a simple combinational digital
controller using Verilog HDL. The controller produces a one-bit output
based on `reset`, `enable`, `input_a`, and `input_b`.

## 2. Objective

Implement the specified Boolean logic in Verilog and verify its behavior
through behavioral simulation in AMD Vivado 2025.2.

## 3. Tools Used

-   Verilog HDL
-   AMD Vivado 2025.2
-   Behavioral simulation

## 4. Design Specification

  Signal       Direction     Width Description
  ------------ ----------- ------- --------------------
  `reset`      Input         1 bit Reset control
  `enable`     Input         1 bit Enables the output
  `input_a`    Input         1 bit First data input
  `input_b`    Input         1 bit Second data input
  `output_y`   Output        1 bit Controller output

## 5. Boolean Expression

``` verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

The output is HIGH only when `reset = 0`, `enable = 1`, `input_a = 1`,
and `input_b = 1`. For the other 15 valid binary combinations, the
output is LOW.

## 6. Verification Method

The testbench applies all 16 combinations of the four one-bit inputs.
For each combination, it calculates the expected output from the Boolean
expression and compares it with the observed DUT output. A test is PASS
when expected and observed values match; PASS does not mean the output
must be HIGH.

### Additional checks

-   **T02 --- Unknown input:** `input_a` is set to `X`; the simulation
    observes `output_y = X`. This demonstrates unknown-value
    propagation, not automatic detection of a physically missing input.
-   **T03 --- Invalid value:** A separate testbench variable is assigned
    decimal 2 and checked against the permitted range 0--1. This is a
    testbench-side range check, not rejection logic in the synthesizable
    DUT. A one-bit DUT input cannot represent decimal 2.

## 7. Simulation Results

  Test                                   Result
  -------------------------------------- -----------------------------
  T01 --- 16 valid binary combinations   16 matched
  Normal test PASS count                 16
  Normal test FAIL count                 0
  T02 --- Unknown-value propagation      Demonstrated (`X` observed)
  T03 --- Testbench range check          Invalid value 2 detected

T02 and T03 are additional demonstrations and are not included in the 16
normal binary comparisons.

## 8. Evidence

Save these screenshots in the Task 2 evidence folder after capturing
them from Vivado: - `Task_02_Simulation_Results.png` --- Tcl Console
showing the normal results and T02/T03 messages. -
`Task_02_Waveform.png` --- waveform showing the input and output
signals.

## 9. Suggested Folder Structure

``` text
Task_02_Write_Verilog/
├── 01_Input_Data/
├── 02_Verilog_Design/
│   └── digital_controller.v
├── 03_Simulation/
│   ├── digital_controller_tb.v
│   ├── 01_Verilog_Validation_Results.csv
│   ├── 02_Verification_Summary.docx
│   └── Evidence/
│       ├── Task_02_Simulation_Results.png
│       └── Task_02_Waveform.png
└── 04_Documentation/
    └── README.md
```

Adjust folder names in this example if the actual Task 2 folder
structure differs.

## 10. Scope and Limitations

This work verifies the combinational Boolean function in simulation; it
does not claim FPGA hardware testing. T02 demonstrates Verilog
four-state simulation behavior. T03 checks a separate testbench
variable. Neither test implements physical missing-input detection or
hardware-level invalid-value rejection.

## 11. Conclusion

The digital controller was implemented in Verilog HDL and verified
through behavioral simulation in AMD Vivado 2025.2. All 16 valid binary
input combinations matched the expected Boolean output, producing 16
PASS and 0 FAIL. Additional testbench checks demonstrated unknown-value
propagation and detection of an out-of-range test value.
