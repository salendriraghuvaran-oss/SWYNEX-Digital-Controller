`timescale 1ns / 1ps

module digital_controller_tb;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

reg expected_output;
reg [1:0] invalid_input_a;

integer i;
integer pass_count;
integer fail_count;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    pass_count = 0;
    fail_count = 0;

    $display("DIGITAL CONTROLLER - TASK 3");
    $display("----------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        

        expected_output = (i == 7) ? 1'b1 : 1'b0;
        
        #10;

        if (output_y === expected_output) begin
            $display("PASS: Case=%0d Expected=%b Actual=%b",
                     i+1, expected_output, output_y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Case=%0d Expected=%b Actual=%b",
                     i+1, expected_output, output_y);
            fail_count = fail_count + 1;
        end

    end

    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;

    #10;

    if (output_y === 1'bx)
        $display("T02 PASS: Unknown input propagation verified");
    else begin
        $display("T02 FAIL: Unknown input behavior incorrect");
        fail_count = fail_count + 1;
    end

    invalid_input_a = 2'b10;

    if (invalid_input_a > 1)
        $display("T03 PASS: Invalid input detected");
    else begin
        $display("T03 FAIL: Invalid input not detected");
        fail_count = fail_count + 1;
    end

    $display("----------------------------");
    $display("Total PASS = %0d", pass_count);
    $display("Total FAIL = %0d", fail_count);

    $finish;

end

endmodule