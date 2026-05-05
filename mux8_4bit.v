module mux8_4bit (
    input  [3:0] D0, D1, D2, D3, D4, D5, D6, D7,
    input  [2:0] S,
    output reg [3:0] Y
);

always @(*) begin
    case (S)
        3'd0: Y = D0;
        3'd1: Y = D1;
        3'd2: Y = D2;
        3'd3: Y = D3;
        3'd4: Y = D4;
        3'd5: Y = D5;
        3'd6: Y = D6;
        3'd7: Y = D7;
        default: Y = 4'b0000;
    endcase
end

endmodule
