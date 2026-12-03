// sw7 is control
// when off (0) makes only 0-9 display, everything beyond 9 turns off display (nothing) 
// when on (1) makes 0-9 and A-F display

module seven_seg(
    input [2:0] led_val,
    output [3:0] seg_an,
    output reg [6:0] seg_cat
        );
assign seg_an[3:0] = 4'b1110;
always @(*) begin
   case (led_val)
        3'b000 : seg_cat = 7'b1000000; // 0
        3'b001 : seg_cat = 7'b1111001; // 1
        3'b010 : seg_cat = 7'b0100100; // 2
        3'b011 : seg_cat = 7'b0110000; // 3 
        3'b100 : seg_cat = 7'b0011001; // 4 
        3'b101 : seg_cat = 7'b0010010; // 5
        3'b110 : seg_cat = 7'b0000011; // 6
       
        default : seg_cat = 7'b1111111; 
    endcase

end
endmodule
 

module main(
        input clk, rst,
        output [2:0] led,
        output wire [6:0] seg_cat,
        output wire [3:0] seg_an
        );
     
localparam constantNumber = 50000000;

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
    if (rst ) //fill in the blank here
        // How Output reacts when Reset Is Asserted
        Q <= 3'b000; 
    else if (Q == 3'b101')
        q <= 3'b000;
    else
        // How Output reacts when Rising Edge of Clock Arrives?
        Q <= Q + 'b1; // ment the counter
end
assign led = Q;
seven_seg sv(led, seg_an, seg_cat);

endmodule
