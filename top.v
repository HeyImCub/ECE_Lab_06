// Implement top level module
module top(
    input [7:0] sw,
    output [5:0] led
);
    light house_light (
        .downstairs(sw[0]),
        .upstairs(sw[1]),
        .stair_light(led[0])
    );
    
    adder one_bit(
        .A(sw[2]),
        .B(sw[3]),
        .Y(led[1]),
        .Carry(led[2])
    );
    wire carry;  
     full_adder lsb_adder(
        .A(sw[4]),
        .B(sw[6]),   
        .Cin(1'b0),
        .Cout(carry),
        .Y(led[3])
     );
     
     full_adder msb_adder(
        .A(sw[5]),
        .B(sw[7]),   
        .Cin(carry),
        .Cout(led[5]),
        .Y(led[4])
     );

endmodule