module and_tb();

reg a,b;
wire sum,carry;

half_adder dut(.a(a),.b(b),.sum(sum),.carry(carry));

initial begin
    a=0; b=0;
    #5 a=0; b=1;
    #5 a=1; b=0;
    #5 a=1; b=1;
    #5;
end

always @(a,b)
    $display("time=%0t INPUT VALUE:a=%b b=%b OUTPUT VALUE: sum=%b carry=%b",
             $time,a,b,sum,carry);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,and_tb);
end

endmodule
