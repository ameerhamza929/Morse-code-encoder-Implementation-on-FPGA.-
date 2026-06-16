`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/11/2026 01:12:50 PM
// Design Name: 
// Module Name: display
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


module display (
    input logic CLK, // 100 MHz board clock
    input logic [3:0] SW,
    input logic saved,
    output logic [6:0] seg, // shared cathodes CA-CG
    output logic dp, // decimal point (off)
    output logic [7:0] an // digit anodes, active-LOW
);
    

       
    wire [6:0] seg_A1;   
    seg7dec u_A (.digit(SW), .seg(seg_A1));
   
    
    
    
    
   
    logic [63:0] cnt;
    always_ff @(posedge CLK) begin
        cnt <=  cnt + 1;
        if(cnt>64'd650000) cnt<=64'd0;
     end   
     
     
     always_comb begin
        an = 8'b11111111;
    
        if (cnt < 130000) begin
            an = 8'b11111110;
            if(saved)
                seg = 7'b1000000;
            else
                seg = seg_A1; 
        end
        else if (cnt < 260000) begin
            an = 8'b11111101;
            if(saved)
                seg = 7'b0000110;
            else
                seg = 7'b0111111;
        end
        else if (cnt < 390000) begin
            an = 8'b11111011;
            if(saved)
                seg = 7'b1000001;
            else
                seg = 7'b0111111;
        end
        else if (cnt < 520000) begin
            an = 8'b11110111;
            if(saved)
                seg = 7'b00001000;
            else
                seg = 7'b0111111;
        end
        else if (cnt < 650000) begin
            an = 8'b11101111;
            if(saved)
                seg = 7'b0010010;
            else
                seg = 7'b0111111;
        end
//        else if (cnt < 780000) begin
//            an = 8'b11011111;
//            if(saved)
//                seg = 7'b0010010;
//            else
//                seg = 7'b0111111;
//        end        
    end
    // Complete the missing logic
    assign dp = 1'b1 ; // decimal point off
     
     

endmodule
