`timescale 1ns/1ps

module tb_mux8_4bit;

reg [3:0] D0, D1, D2, D3, D4, D5, D6, D7;
reg [2:0] S;
wire [3:0] Y;

mux8_4bit uut (
    .D0(D0), .D1(D1), .D2(D2), .D3(D3),
    .D4(D4), .D5(D5), .D6(D6), .D7(D7),
    .S(S),
    .Y(Y)
);

initial begin
    // ??????? ????? ???????? ??????
    D0 = 4'b0001;
    D1 = 4'b0010;
    D2 = 4'b0011;
    D3 = 4'b0100;
    D4 = 4'b0101;
    D5 = 4'b0110;
    D6 = 4'b0111;
    D7 = 4'b1000;

    S = 0; #10;
    S = 1; #10;
    S = 2; #10;
    S = 3; #10;
    S = 4; #10;
    S = 5; #10;
    S = 6; #10;
    S = 7; #10;

    $stop;
end

endmodule
