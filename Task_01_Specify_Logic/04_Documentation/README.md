# DIGITAL CONTROLLER – SWYNEX INTERNSHIP

## Project Information

- **Organization:** SWYNEX Technologies
- **Internship Domain:** VLSI Design
- **Project:** Digital Controller (Simulated)
- **Task:** Task 1 – Specify Logic
- **Intern:** Salendri Raghuvaran
- **College:** Anurag University
- **Department:** Electronics and Communication Engineering

## 1. Project Overview

This project focuses on specifying the logical behaviour of a digital controller using Boolean logic.

The controller uses four binary inputs: Reset, Enable, Input A and Input B. Based on these inputs, it generates a single-bit output.

The project follows the practice dataset and design instructions supplied by SWYNEX Technologies.

## 2. Boolean Expression

The derived Boolean expression is:

\[
Y = \overline{R}\cdot E\cdot A\cdot B
\]

The output becomes HIGH only when Reset is LOW and all remaining inputs are HIGH.

## 3. Project Structure

```text
SWYNEX_Digital_Controller/
│
└── Task_01_Specify_Logic/
    │
    ├── 01_Input_Data/
    │
    ├── 02_Logic_Design/
    │   ├── 01_Logic_Specification.docx
    │   ├── 02_Truth_Table.docx
    │   └── 03_Logic_Diagram.png
    │
    ├── 03_Validation/
    │   ├── 01_Validation_Results.csv
    │   └── 02_Validation_Summary.docx
    │
    └── 04_Documentation/
        └── README.md
```

## 4. Design Deliverables

The following deliverables are prepared:

- Logic specification
- Complete 16-row truth table
- Boolean expression
- Gate-level logic diagram
- Design assumptions
- Validation results
- Validation summary

## 5. Validation

Three validation scenarios were considered:

1. Normal input validation.
2. Missing or empty input identification.
3. Binary constraint violation identification.

The checks were documented using manual Boolean evaluation and input inspection.

No automated input-validation mechanism was implemented as part of these checks.

## 6. Tools and Technologies

- Boolean Algebra
- Digital Logic Design
- Microsoft Excel
- Microsoft Word
- Visual Studio Code (for documentation)

## 7. Limitations

The current task covers logic specification and initial manual validation.

Verilog implementation, functional simulation and hardware-level verification are not claimed as completed deliverables of this task.

The supplied dataset does not specify clocking behaviour or synchronous/asynchronous reset timing.

## 8. Conclusion

Task 1 establishes the logical foundation for the Digital Controller project.

The derived Boolean expression, truth table, logic diagram and validation records provide the reference for subsequent design and verification activities.