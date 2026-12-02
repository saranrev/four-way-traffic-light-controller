
`timescale 1ns / 1ps

module traffic_controller_tb;

    reg clk;
    reg reset;

    wire [2:0] ns_light;
    wire [2:0] ew_light;

    
    wire NS_RED;
    wire NS_YELLOW;
    wire NS_GREEN;

    
    wire EW_RED;
    wire EW_YELLOW;
    wire EW_GREEN;

    
    traffic_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );


    assign NS_RED    = ns_light[2];
    assign NS_YELLOW = ns_light[1];
    assign NS_GREEN  = ns_light[0];

    assign EW_RED    = ew_light[2];
    assign EW_YELLOW = ew_light[1];
    assign EW_GREEN  = ew_light[0];

    
    always #5 clk = ~clk;


    initial begin
        clk = 0;
        reset = 1;

        #10 reset = 0;

        #100;
 $finish;
                                                                                                                                                                                                                                                                                     
    end

endmodule
