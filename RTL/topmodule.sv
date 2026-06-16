`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

// 
//////////////////////////////////////////////////////////////////////////////////


module topmodule(
    input clk,
    input [3:0] SW,
    input rst,
    input mode,
    input btn1,
    //input btn2,
    input done,
    output LED
//    output [6:0]seg,
//    output [7:0]anode,
//    output dp
    );
    
    wire dotordash;
    wire enable;
    wire valid;
    wire ened;
    wire [23:0] databus;
    wire [3:0] count;
    wire [29:0] encoded_bus;
    wire allprinted;
   
//   wire clk;
//   clock_divider clocked(
//        .clk(clock),
//        .rst(rst),
//        .clk_out(clk)
//    );
    
    FSMmode1 FSM(
    .clk(clk),
    .rst(rst),
    .en(enable),
    .databus(encoded_bus),
    .valid(valid),
    .count(count),
    .LED(LED),
    .allprinted(allprinted)
//    .ened(ened)
    );
    
    wire saved;
   
   //wire enable;
   modehandler MOODED(
        .clk(clk),
        .rst(rst),
        .mode(mode),
        .btn1(btn1),
    //    .btn2(btn2),
        .done(done),
        .SW(SW),
        .databus(databus),
        .count(count),
        .enable(enable),
        .valid(valid),
        .allprinted(allprinted),
        .saved(saved)
    );
    
    
//   display disp(
//        .CLK(clock), // 100 MHz board clock
//        .SW(SW),
//        .saved(saved),
//        .seg(seg), // shared cathodes CA-CG
//        .dp(dp), // decimal point (off)
//        .an(anode) // digit anodes, active-LOW
//    );
    
    
    genvar i;
    generate 
        for(i = 0; i<6; i=i+1)begin
            Moorse_encoder moorse(
                .digit(databus[(i*4)+:4]),
                .morse(encoded_bus[(i*5)+:5])
            );
        end
    endgenerate
    

    
 
endmodule
