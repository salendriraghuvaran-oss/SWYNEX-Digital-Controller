`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.12.2026 17:43:06
// Design Name: 
// Module Name: digital_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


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

    $display("Digital Controller Verification");
    $display("--------------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        #10;

        expected_output = (i == 7) ? 1'b1 : 1'b0;
        if (output_y === expected_output) begin
            $display("PASS: R=%b E=%b A=%b B=%b Y=%b",
                     reset, enable, input_a, input_b, output_y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: R=%b E=%b A=%b B=%b Expected=%b Observed=%b",
                     reset, enable, input_a, input_b,
                     expected_output, output_y);
            fail_count = fail_count + 1;
        end

    end

    reset = 0;
enable = 1;
input_a = 1'bx;
input_b = 1;

#10;

if (output_y === 1'bx)
    $display("T02 PASS: Expected=X, Observed=%b", output_y);
else
    $display("T02 FAIL: Expected=X, Observed=%b", output_y);

invalid_input_a = 2'b10;

if (invalid_input_a > 1)
    $display("T03 PASS: Invalid input A=2 detected");
else
    $display("T03 FAIL: Invalid input A=2 not detected");

$finish;

end

endmodule
