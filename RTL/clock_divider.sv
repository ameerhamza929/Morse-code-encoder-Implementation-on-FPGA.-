`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ameer Hamza

// 
//////////////////////////////////////////////////////////////////////////////////



module clock_divider #(
    parameter board_freq = 100000000,
    parameter req_freq   = 1
)(
    input  logic clk,
    input  logic rst,
    output logic clk_out
);

localparam integer max_count = board_freq/(2*req_freq);

logic [$clog2(max_count)-1:0] count;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        count   <= 0;
        clk_out <= 0;
    end
    else begin
        if (count == max_count) begin
            count   <= 0;
            clk_out <= ~clk_out;
        end
        else begin
            count <= count + 1;
        end
    end
end

endmodule
