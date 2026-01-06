cat << 'EOF' > src/priority_controller.v
module priority_controller(
    input emergency,
    output reg priority_active
);

always @(*) begin
    priority_active = emergency ? 1'b1 : 1'b0;
end

endmodule
EOF
