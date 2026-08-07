`timescale 1ns/1ps

module cache_top(

    input clk,
    input reset,
    input chip_enable,
    input write_enable,
    input way_select,
    input set,

    output [31:0] data_out,
    output hit,
    output miss,
    output valid,
    output [3:0] led

);

// Fixed Tag and Data
wire [3:0] tag = 4'b0001;
wire [31:0] data_in = 32'b00010010001101000101011000000101;

cache_controller uut (

    .clk(clk),
    .reset(reset),

    .chip_enable(chip_enable),
    .write_enable(write_enable),

    .way_select(way_select),
    .set(set),

    .tag(tag),
    .data_in(data_in),

    .data_out(data_out),

    .hit(hit),
    .miss(miss),
    .valid(valid)

);

assign led = data_out[3:0];

endmodule
