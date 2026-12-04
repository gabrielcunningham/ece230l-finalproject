//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

wire [5:0] fa_carry;
wire [5:0] fa_out;
wire [5:0] d_out;
wire ResetState;

genvar i;
generate

    // Full adders to add 1 every clock cycle

    full_adder fa0(
        .A(1'b0),
        .B(d_out[0]),
        .Cin(en),
        .Y(fa_out[0]),
        .Cout(fa_carry[0])
    );
    
    for (i = 1; i < 6; i = i + 1) begin
    
        full_adder fa_gen(
            .A(1'b0),
            .B(d_out[i]),
            .Cin(fa_carry[i - 1]),
            .Y(fa_out[i]),
            .Cout(fa_carry[i])
        );
    
    end
    
    // D latches that hold the new value until the next clock cycle
    
    for (i = 0; i < 6; i = i + 1) begin
        
        d_flip dff(
            .Default(1'b0),
            .D(fa_out[i]),
            .clk(clk),
            .reset(rst | ResetState),
            .Q(d_out[i])
        );
        
    end

endgenerate 

// 60_10 == 111100_2, resets immediately (asynchronously) therefore not needing to be 59_10
assign ResetState = d_out == 6'b111100;

assign state = d_out;
   
endmodule




