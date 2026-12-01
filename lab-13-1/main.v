// sw7 is control
// when off (0) makes only 0-9 display, everything beyond 9 turns off display (nothing) 
// when on (1) makes 0-9 and A-F display

module main(
    input [2:0] led_val,
    output [3:0] seg_an,
    output reg [6:0] seg_cat
        );
assign seg_an[3:0] = 4'b0000;
function [6:0] cathodeSeq (input [2:0] led_val);
    case (sw)
        3'b000 : cathodeSeq = 7'b1000000; // 0
        3'b001 : cathodeSeq = 7'b1111001; // 1
        3'b010 : cathodeSeq = 7'b0100100; // 2
        3'b011 : cathodeSeq = 7'b0110000; // 3 
        3'b100 : cathodeSeq = 7'b0011001; // 4 
        3'b101 : cathodeSeq = 7'b0010010; // 5
        3'b110 : cathodeSeq = 7'b0000011; // 6
        //4'b0111 : cathodeSeq = 7'b1111000; // 7
        //4'b1000 : cathodeSeq = 7'b0000000; // 8
        //4'b1001 : cathodeSeq = 7'b0011000; // 9
        //4'b1010 & master : cathodeSeq = 7'b0001000; // A
        //4'b1011 & master : cathodeSeq = 7'b0000011; // b 
        //4'b1100 & master : cathodeSeq = 7'b1000110; // C 
        //4'b1101 & master : cathodeSeq = 7'b0100001; // d 
        //4'b1110 & master : cathodeSeq = 7'b0000110; // E 
        //4'b1111 & master : cathodeSeq = 7'b0001001; // F
        default : cathodeSeq = 7'b1111111; 
    endcase
endfunction
always @(*) begin
   seg_cat[6:0] = cathodeSeq(led_val[2:0]); 

end

 

module main(
        input clk, rst,
        output [2:0] led
        );
     
localparam constantNumber = 100000000;

reg [31:0] count;

always @ (posedge(clk), posedge(rst))
begin
    if (rst == 1'b1)
        count <= 32'b0; // reset button asserted
    else if (count == constantNumber - 1) // last count number has been reached
        count <= 32'b0;
    else
        count <= count + 1; // else keep counting 
end
reg clk_div;
always @ (posedge(clk), posedge(rst))
begin
    if (rst == 1'b1)
        clk_div <= 1'b0;
    else if (count == constantNumber - 1) // if constant is reached then flip the clock.
        clk_div <= ~clk_div;
    else
        clk_div <= clk_div; // else keep counting
end
reg [2:0] Q;
always @ (posedge(clk_div), posedge(rst))	// When will Always Block Be Triggered
begin
    if (rst) //fill in the blank here
        // How Output reacts when Reset Is Asserted
        Q <= 3'b000; 
    else
        // How Output reacts when Rising Edge of Clock Arrives?
        Q <= Q + 'b1; // ment the counter
end
assign led = Q;

endmodule
