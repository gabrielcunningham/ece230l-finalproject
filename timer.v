//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

wire [5:0] d_out;
wire [5:0] d_next;
wire [5:0] d_in = load ? load_value : (en ? d_next : d_out);

genvar i;
generate

    for (i = 0; i < 6; i = i + 1) begin
    
        d_flip dff(
            .Default(0),
            .D(d_in[i]),
            .clk(clk),
            .reset(rst),
            .Q(d_out[i])
        );
    
    end

endgenerate

wire stillOnes = d_out[5] | d_out[4] | d_out[3] | d_out[2] | d_out[1] | d_out[0];
assign d_next[0] = ~d_out[0] & stillOnes;
assign d_next[1] = (d_out[1] ^ ~d_out[0]) & stillOnes;
assign d_next[2] = (d_out[2] ^ (~d_out[1] & ~d_out[0])) & stillOnes;
assign d_next[3] = (d_out[3] ^ (~d_out[2] & ~d_out[1] & ~d_out[0])) & stillOnes;
assign d_next[4] = (d_out[4] ^ (~d_out[3] & ~d_out[2] & ~d_out[1] & ~d_out[0])) & stillOnes;
assign d_next[5] = (d_out[5] ^ (~d_out[4] & ~d_out[3] & ~d_out[2] & ~d_out[1] & ~d_out[0])) & stillOnes;

assign state = d_out;

endmodule