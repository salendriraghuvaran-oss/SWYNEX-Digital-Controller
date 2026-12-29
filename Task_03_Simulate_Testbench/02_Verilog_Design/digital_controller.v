module digital_controller(input reset,
input enable,
input input_a,
input input_b,
output wire output_y);

assign output_y = (~reset) & enable  & input_a & input_b;

endmodule