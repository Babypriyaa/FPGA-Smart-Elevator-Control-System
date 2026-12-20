`timescale 1ns / 1ps
module Elevator_controlsys_tb;

    reg clk;
    reg reset;
    reg [1:0] requested_floor;
    reg emergency_stop;
    reg [2:0] floor_sensor;

    wire [1:0] current_floor;
    wire motor_up;
    wire motor_down;
    wire door_open;
    wire alarm;
    wire [1:0] direction;


    Elevator_control uut (

        .clk(clk),
        .reset(reset),

        .requested_floor(requested_floor),
        .emergency_stop(emergency_stop),
        .floor_sensor(floor_sensor),

        .current_floor(current_floor),
        .motor_up(motor_up),
        .motor_down(motor_down),
        .door_open(door_open),

        .alarm(alarm),
        .direction(direction)

    );

    always #5 clk = ~clk;

    initial begin

        clk = 1'b0;
        reset = 1'b1;

        requested_floor = 2'b01;   

        emergency_stop = 1'b0;

        floor_sensor = 3'b001;     

        #10;

        reset = 1'b0;

        requested_floor = 2'b11;

        #20;


        floor_sensor = 3'b010;

        #30;

        emergency_stop = 1'b1;

        #20;

        emergency_stop = 1'b0;

        #20;

        floor_sensor = 3'b100;

        #30;

        requested_floor = 2'b01;

        #20;


        floor_sensor = 3'b010;

        #30;

        floor_sensor = 3'b001;

        #30;

        requested_floor = 2'b10;

        #20;

        floor_sensor = 3'b010;

        #30;

        $finish;

    end

endmodule