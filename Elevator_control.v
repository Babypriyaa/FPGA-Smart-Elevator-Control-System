`timescale 1ns / 1ps
module Elevator_control(

    input  clk,
    input reset,
    input [1:0] requested_floor,
    input emergency_stop,
    input [2:0] floor_sensor,

    output reg [1:0] current_floor,
    output reg motor_up,
    output reg motor_down,
    output reg door_open,
    output reg alarm,
    output reg [1:0] direction
);
    always @(*) begin

        case (floor_sensor)

            3'b001:
                current_floor = 2'b01;   

            3'b010:
                current_floor = 2'b10;   

            3'b100:
                current_floor = 2'b11;   

            default:
                current_floor = 2'b00;  

        endcase

    end
    
    reg [1:0] request_reg;

    always @(posedge clk or posedge reset) begin

        if (reset)
            request_reg <= 2'b01;

        else if ((requested_floor >= 2'b01) &&
                 (requested_floor <= 2'b11))
            request_reg <= requested_floor;

    end
    localparam IDLE       = 3'b000;
    localparam MOVE_UP    = 3'b001;
    localparam MOVE_DOWN  = 3'b010;
    localparam DOOR_OPEN  = 3'b011;
    localparam EMERGENCY  = 3'b100;

    reg [2:0] state;
    reg [2:0] next_state;

    always @(posedge clk or posedge reset) begin

        if (reset)
            state <= IDLE;

        else
            state <= next_state;

    end


    always @(*) begin

        next_state = state;
        if (emergency_stop) begin

            next_state = EMERGENCY;

        end

        else begin

            case (state)

                IDLE: begin

                    if (current_floor == 2'b00)
                        next_state = EMERGENCY;

                    else if (request_reg > current_floor)
                        next_state = MOVE_UP;

                    else if (request_reg < current_floor)
                        next_state = MOVE_DOWN;

                    else
                        next_state = DOOR_OPEN;

                end
                MOVE_UP: begin

                    if (current_floor == 2'b00)
                        next_state = EMERGENCY;

                    else if (request_reg == current_floor)
                        next_state = DOOR_OPEN;

                    else if (request_reg < current_floor)
                        next_state = MOVE_DOWN;

                    else
                        next_state = MOVE_UP;

                end


                MOVE_DOWN: begin

                    if (current_floor == 2'b00)
                        next_state = EMERGENCY;

                    else if (request_reg == current_floor)
                        next_state = DOOR_OPEN;

                    else if (request_reg > current_floor)
                        next_state = MOVE_UP;

                    else
                        next_state = MOVE_DOWN;

                end


              

                DOOR_OPEN: begin

                    if (emergency_stop)
                        next_state = EMERGENCY;

                    else if (request_reg > current_floor)
                        next_state = MOVE_UP;

                    else if (request_reg < current_floor)
                        next_state = MOVE_DOWN;

                    else
                        next_state = DOOR_OPEN;

                end


                EMERGENCY: begin

                    if (emergency_stop)
                        next_state = EMERGENCY;

                    else if (current_floor == 2'b00)
                        next_state = EMERGENCY;

                    else if (request_reg > current_floor)
                        next_state = MOVE_UP;

                    else if (request_reg < current_floor)
                        next_state = MOVE_DOWN;

                    else
                        next_state = DOOR_OPEN;

                end


                default:
                    next_state = EMERGENCY;

            endcase

        end

    end


  
    always @(*) begin

       
        motor_up   = 1'b0;
        motor_down = 1'b0;
        door_open  = 1'b0;
        alarm      = 1'b0;
        direction  = 2'b00;

        case (state)

           

            IDLE: begin

                motor_up   = 1'b0;
                motor_down = 1'b0;
                door_open  = 1'b0;
                direction  = 2'b00;

            end
            MOVE_UP: begin

                motor_up   = 1'b1;
                motor_down = 1'b0;
                door_open  = 1'b0;
                direction  = 2'b01;

            end
            MOVE_DOWN: begin

                motor_up   = 1'b0;
                motor_down = 1'b1;
                door_open  = 1'b0;
                direction  = 2'b10;

            end

            DOOR_OPEN: begin

                motor_up   = 1'b0;
                motor_down = 1'b0;
                door_open  = 1'b1;

                direction  = 2'b00;

            end

            EMERGENCY: begin

                motor_up   = 1'b0;
                motor_down = 1'b0;
                door_open  = 1'b0;

                direction  = 2'b00;

                alarm      = 1'b1;

            end


            default: begin

                motor_up   = 1'b0;
                motor_down = 1'b0;
                door_open  = 1'b0;
                direction  = 2'b00;
                alarm      = 1'b1;

            end

        endcase

    end

endmodule