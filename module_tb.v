`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 21:26:37
// Design Name: 
// Module Name: module_tb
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



`timescale 1ns / 1ps

module traffic_light_controller_tb;

    reg clk;
    reg rst;
    reg x;

    wire Highway_green;
    wire Highway_yellow;
    wire Highway_red;

    wire country_green;
    wire country_yellow;
    wire country_red;

    // Instantiate the DUT
    module_traffic_light_controller #(
        .YELLOW_COUNT(3),
        .ALL_RED_COUNT(2)
    ) DUT (
        .clk(clk),
        .rst(rst),
        .x(x),

        .Highway_green(Highway_green),
        .Highway_yellow(Highway_yellow),
        .Highway_red(Highway_red),

        .country_green(country_green),
        .country_yellow(country_yellow),
        .country_red(country_red)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial
    begin
        // Initial values
        clk = 0;
        rst = 1;
        x = 0;

        // Apply reset
        #20;
        rst = 0;

        // Vehicle detected on country road
        #20;
        x = 1;

        // Keep vehicle detected until country road gets green
        #120;
        x = 1;

        // Vehicle leaves country road
        #20;
        x = 0;

        // Continue simulation
        #150;

        $finish;
    end

endmodule
