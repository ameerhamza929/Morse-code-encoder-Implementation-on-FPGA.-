`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 

// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module modehandler(
    input clk,
    input rst,
    input mode,
    input btn1,
//    input btn2,
    input done,
    input [3:0]SW,
    input allprinted,
    output logic [23:0]databus,
    output logic [3:0] count,
    output logic enable,
    output logic valid,
    output logic saved
    );
    
    localparam numberofstates = 10;
    logic [3:0] reg_array [0:5];
    logic [$clog2(numberofstates)-1:0] state,next_state;
    
    localparam S0 = 0,
               S1 = 1,
               S2 = 2,
               S3 = 3,
               S4 = 4,
               S5 = 5,
               S6 = 6,
               S7 = 7,
               S8 = 8;
    
    always@(posedge clk or posedge rst)begin
        if(rst)begin
            state <= S0;
            count <= 0;
            enable <=0;
            valid <= 0;
        end
        else begin
            state <= next_state;
            enable <=0;
            valid <=0;
            if(state == S0 || allprinted == 1)
                count <= 0;
            if(state == S1 && btn1)begin
                count <= count + 1;
                if(!mode )begin
                    enable <= 1;
                    valid <= 1;
                end
            end
//            if(state == S1)begin   // condition when mode = 1 and we got to move the FSM forward
//                if(mode && done)begin
//                    enable <= 1;
//                    valid <= 1;
//                end     
//            end
//            if(state == S2 && btn1 )
//                count <= count + 1;
            if(state == S3 && btn1)begin
                count <= count + 1;
                if(done)begin
                    enable <= 1;
                    valid <= 1;
                end
            end
            if(state == S4)begin
                if(btn1)begin
                    count <= count + 1;
                end
                if(done)begin
                    enable <= 1;
                    valid <= 1;
                end
            end
            if(state == S5)begin
                if(btn1)begin
                    count <= count + 1;
                end
                if(done)begin
                    enable <= 1;
                    valid <= 1;
                end
            end
            if(state == S6)begin
                if(btn1)begin
                    count <= count + 1;
                end
                if(done)begin
                    enable <= 1;
                    valid <= 1;
                end
            end
            if(state == S7)begin
                if(btn1)begin
                    count <= count + 1;
                end
                if(done)begin
                    enable <= 1;
                    valid <= 1;
                end
            end
            if(state == S8)begin
                if(done)begin
                    enable <= 1;
                    valid <= 1;
                end
            end
        end
    
    end
    
    integer j;
    always@(posedge clk or posedge rst)begin
        if(rst)begin
            saved <=0;
            for(j = 0; j<6; j++)begin
                reg_array[j] = 4'd0;
            end
        end
        else begin
            saved <=0;
            if(state == S1 && btn1)begin
                reg_array[0] <= SW;
                saved <= 1;
            end
//            if(state == S2)
//                reg_array[0] <= SW;
            if(state == S3 && btn1)begin
                reg_array[1] <= SW;
                saved <= 1;
            end
            if(state == S4 && btn1)begin
                reg_array[2] <= SW;
                saved <= 1;
            end
            if(state == S5 && btn1)begin
                reg_array[3] <= SW;
                saved <= 1;
            end
            if(state == S6 && btn1)begin
                reg_array[4]<= SW;
                saved <= 1;
            end
            if(state == S7 && btn1)begin
                reg_array[5] <= SW;
                saved <= 1;
            end
        end
    end
    
   
    
    always@(*)begin
        case(state)
            S0:begin
                next_state = S1;
            end
            S8:begin
                next_state = (allprinted)?((mode) ? S2:S1):S8;
            end
            S1:begin
                next_state = (btn1) ?((mode) ? S3:S8):S1;
            end

            S3:begin
                next_state = (done)? S8:((btn1) ? S4:S3);
            end
            S4:begin
                next_state = (done)? S8:((btn1) ? S5:S4);
            end
            S5:begin
                next_state = (done)? S8:((btn1) ? S6:S5);
            end
            S6:begin
                next_state = (done)? S8:((btn1) ? S7:S6);
            end
            S7:begin
                next_state = (done)? S8:S7;
            end
        endcase
    end
    
    genvar i;
    generate 
        for(i = 0; i<6; i = i+1)begin
            assign databus[(i*4)+3:i*4] = reg_array[i];
        end
    endgenerate
    
endmodule
