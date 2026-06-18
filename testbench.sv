`timescale 1ns/1ps

module tb_alu;

reg [7:0] A,B;
reg [3:0] ALU_Sel;

wire [7:0] ALU_Out;
wire CarryOut;

integer i;

alu test_unit(
    A,
    B,
    ALU_Sel,
    ALU_Out,
    CarryOut
);

initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0,tb_alu);

    A = 8'h0A;
    B = 8'h02;
    ALU_Sel = 4'h0;

    for(i=0;i<16;i=i+1)
    begin
        ALU_Sel = i;
        #10;
    end

    A = 8'hF6;
    B = 8'h0A;

    #20;

    $finish;

end

endmodule