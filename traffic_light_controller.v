cat << 'EOF' > src/traffic_light_controller.v
module traffic_light_controller(
    input clk,
    input reset,
    input emergency,
    output reg [2:0] NS,
    output reg [2:0] EW
);

parameter GREEN  = 3'b001;
parameter YELLOW = 3'b010;
parameter RED    = 3'b100;

reg [1:0] state;

parameter NS_GREEN  = 2'b00;
parameter NS_YELLOW = 2'b01;
parameter EW_GREEN  = 2'b10;
parameter EW_YELLOW = 2'b11;

always @(posedge clk or posedge reset) begin
    if (reset)
        state <= NS_GREEN;
    else if (emergency)
        state <= NS_GREEN;
    else begin
        case(state)
            NS_GREEN:  state <= NS_YELLOW;
            NS_YELLOW: state <= EW_GREEN;
            EW_GREEN:  state <= EW_YELLOW;
            EW_YELLOW: state <= NS_GREEN;
        endcase
    end
end

always @(*) begin
    case(state)
        NS_GREEN:  begin NS = GREEN;  EW = RED;    end
        NS_YELLOW: begin NS = YELLOW; EW = RED;    end
        EW_GREEN:  begin NS = RED;    EW = GREEN;  end
        EW_YELLOW: begin NS = RED;    EW = YELLOW; end
        default:   begin NS = RED;    EW = RED;    end
    endcase
end

endmodule
EOF
