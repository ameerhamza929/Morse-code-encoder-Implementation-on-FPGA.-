`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Arcana Semi
// Engineer: Ameer Hamza
// 
// Create Date: 06/07/2026 10:56:13 PM
// Design Name: 
// Module Name: FSMmode1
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


module FSMmode1(
    input clk,
    input rst,
    input en,
    input [29:0] databus,
    input valid,
//    input dotordash,
    input [3:0]count,
    output logic LED,
    output logic allprinted
    );
    
    localparam numberofstates = 8;
    logic [3:0]counter;
    logic [3:0]digit_count;
    logic dotordash;
    logic [$clog2(numberofstates)-1:0] state,next_state;
    logic [4:0] shift_reg[0:5];
    localparam S0 = 0,
               S1 = 1,
               S2 = 2,
               S3 = 3,
               S4 = 4,
               S5 = 5,
               S6 = 6;
    
    always@(posedge clk or posedge rst)begin
        if(rst)begin
            state <= S0;
//            ened <=0;
        end
        else begin
//            ened <=1'b0;
            state <= next_state;
            if(state == S1 && !dotordash)begin
//                ened<= 1'b1;
            end
//            if (state == S3)begin
//                ened<= 1'b1;
//            end
        end
    
    end
    integer i,j;
    
   always@(posedge clk or posedge rst)begin
         if(rst)begin
             for (i=0; i<6; i=i+1)begin 
                 shift_reg[i] <= 0;
             end
             dotordash <= 0;
         end
         else begin
             if(valid)begin
                for(j = 0; j<6; j=j+1)begin
                    shift_reg[j]<= databus[(j*5)+:5];
                end
             end
//             if(state == S1 && !dotordash)begin
//                    shift_reg[digit_count] <= shift_reg[digit_count]<<1;
//                    dotordash <= shift_reg[digit_count][4];
//            end
            if (state == S6)begin
                    shift_reg[digit_count] <= shift_reg[digit_count]<<1;
                    dotordash <= shift_reg[digit_count][4];
            end
             
         end
            
    end
   always@(posedge clk or posedge rst)begin
        if(rst)begin
            digit_count <= 0;
            allprinted <= 0;
        end
        else begin
            allprinted <= 0;
            if(state == S4 )begin
                digit_count <= digit_count +1;
            end
            if(state != S0 && digit_count >= count)begin
                digit_count <= 0;
                allprinted <=1; 
            end
        end
   end
   
    always@(posedge clk or posedge rst)begin
        if(rst || state == S0 || counter > 5)begin
            counter <=0;
        end
        else begin
            if(state == S6 )begin
                counter<= counter + 1;
            end
//            if (state == S3)begin
//                counter <= counter + 1;
//            end
        end
    end
    
    always@(*)begin
        case(state)
            S0:begin
                LED = 0;
                next_state = (en) ? S6:S0;
            end
            S6:begin
                LED = 0;
                next_state = (counter < 5) ? S1:S4;
            end
            S1:begin
                LED = 1;
                next_state = (counter <=5) ? ((dotordash) ? S2:S6):S4;
            end
            S2:begin
                LED = 1;
                next_state = S3;
            end
            S3:begin
                LED = 1;
                next_state = (counter <= 5) ? S6:S4;
            end
            S4:begin
                LED = 0;
                next_state = S5;
            end
            S5:begin
                LED = 0;
                next_state = (digit_count < count)? S6:S0;
            end
            
        endcase
    end
    
endmodule
