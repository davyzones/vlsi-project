cat << 'EOF' > sim/traffic_light_tb.v
module traffic_light_tb;

reg clk, reset, emergency;
wire [2:0] NS, EW;

traffic_light_controller uut (
    .clk(clk),
    .reset(reset),
    .emergency(emergency),
    .NS(NS),
    .EW(EW)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    emergency = 0;

    #10 reset = 0;
    #50 emergency = 1;
    #20 emergency = 0;
    #200 $stop;
end

endmodule
EOF
