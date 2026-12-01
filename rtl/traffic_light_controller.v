module traffic_controller(
    input clk,
    input reset,

    output reg [2:0] ns_light,
    output reg [2:0] ew_light
);

    // Light encoding
    parameter RED    = 3'b100;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b001;

    // State encoding
    parameter S0 = 2'b00;
    parameter S1 = 2'b01;
    parameter S2 = 2'b10;
    parameter S3 = 2'b11;

    reg [1:0] state;

    // State transition logic
    always @(posedge clk or posedge reset)
    begin
        if (reset)
            state <= S0;
        else
        begin
            case(state)
                S0: state <= S1;
                S1: state <= S2;
                S2: state <= S3;
                S3: state <= S0;
                default: state <= S0;
            endcase
        end
    end

    // Output logic (Moore FSM)
    always @(*)
    begin
        case(state)
            S0: begin
                ns_light = GREEN;
                ew_light = RED;
            end

            S1: begin
                ns_light = YELLOW;
                ew_light = RED;
            end

            S2: begin
                ns_light = RED;
                ew_light = GREEN;
            end

            S3: begin
                ns_light = RED;
                ew_light = YELLOW;
            end

            default: begin
                ns_light = RED;
                ew_light = RED;
            end
        endcase
    end

endmodule
