cat << 'EOF' > src/clock_divider.v
module clock_divider(
    input clk,
    input reset,
    output reg slow_clk
);

parameter DIVISOR = 50000000;
reg [31:0] count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 0;
        slow_clk <= 0;
    end else if (count == DIVISOR - 1) begin
        count <= 0;
        slow_clk <= ~slow_clk;
    end else begin
        count <= count + 1;
    end
end

endmodule
EOF
