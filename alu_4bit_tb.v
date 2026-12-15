
module alu_4bit_tb;

reg [3:0] A, B;
reg [2:0] sel;
wire [3:0] Y;

alu_4bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y)
);

initial begin
    A = 4'd5; B = 4'd3;

    sel = 3'b000; #10;
    $display("Addition: %d", Y);

    sel = 3'b001; #10;
    $display("Subtraction: %d", Y);

    sel = 3'b010; #10;
    $display("AND: %b", Y);

    sel = 3'b011; #10;
    $display("OR: %b", Y);

    sel = 3'b100; #10;
    $display("XOR: %b", Y);

    $finish;
end

endmodule
