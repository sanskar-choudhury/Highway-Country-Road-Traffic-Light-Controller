`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.12.2026 19:47:25
// Design Name: 
// Module Name: module_traffic_light_controller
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


module module_traffic_light_controller(
input clk,
input rst,
input x,

output reg Highway_green,
output reg Highway_yellow,
output reg Highway_red,
output reg country_green,
output reg country_yellow,
output reg country_red
    );
    
    reg [2:0] state;
    reg [2:0] next_state;
    parameter S0 = 3'b000,
              S1 = 3'b001,
              S2 = 3'b010,
              S3 = 3'b011,
              S4 = 3'b100,
              S5 = 3'b101;
    reg [31:0] count;
    wire timer_done;

    parameter YELLOW_COUNT = 3;
    parameter ALL_RED_COUNT = 2;

    assign timer_done =
        ((state == S1 || state == S4) && count >= YELLOW_COUNT) ||
        ((state == S2 || state == S5) && count >= ALL_RED_COUNT);
    
    always @(posedge clk or posedge rst)
    begin 
       if(rst)
          state <= S0;
       else
          state <= next_state;
    end      
    
    always@(*)
    begin
       case(state)
           
           S0: begin
               if(x == 1'b1)
                   next_state = S1;
               else
                   next_state = S0;
           end
           S1: begin
               if(timer_done)
                   next_state = S2;
               else
                   next_state = S1;
           end
           S2: begin
               if(timer_done)
                   next_state = S3;
               else
                   next_state = S2;
           end
           S3: begin
               if(x == 1'b0)
                   next_state = S4;
               else
                   next_state = S3;
           end
           S4: begin
               if(timer_done)
                   next_state = S5;
               else
                   next_state = S4;
           end
           S5: begin
               if(timer_done)
                   next_state = S0;
               else
                   next_state = S5;
           end
           default: next_state = S0;
        endcase
     end
     always @(posedge clk or posedge rst)
     begin
          if (rst)
              count <= 0;

          else if (state == S1 || state == S2 ||
             state == S4 || state == S5)
     begin
        if (timer_done)
            count <= 0;
        else
            count <= count + 1;
    end

    else
        count <= 0;
    end
    always @(*)
    begin
      case(state)

        S0: begin
            Highway_green = 1;
            Highway_yellow = 0;
            Highway_red = 0;

            country_green = 0;
            country_yellow = 0;
            country_red = 1;
        end

        S1: begin
            Highway_green = 0;
            Highway_yellow = 1;
            Highway_red = 0;

            country_green = 0;
            country_yellow = 0;
            country_red = 1;
        end

        S2: begin
            Highway_green = 0;
            Highway_yellow = 0;
            Highway_red = 1;

            country_green = 0;
            country_yellow = 0;
            country_red = 1;
        end

        S3: begin
            Highway_green = 0;
            Highway_yellow = 0;
            Highway_red = 1;

            country_green = 1;
            country_yellow = 0;
            country_red = 0;
        end

        S4: begin
            Highway_green = 0;
            Highway_yellow = 0;
            Highway_red = 1;

            country_green = 0;
            country_yellow = 1;
            country_red = 0;
        end

        S5: begin
            Highway_green = 0;
            Highway_yellow = 0;
            Highway_red = 1;

            country_green = 0;
            country_yellow = 0;
            country_red = 1;
        end

        default: begin
            Highway_green = 0;
            Highway_yellow = 0;
            Highway_red = 1;

            country_green = 0;
            country_yellow = 0;
            country_red = 1;
        end

      endcase
  end
endmodule
