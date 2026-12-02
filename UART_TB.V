module uart_tb;

reg clk;

reg rst;

reg start1;

reg [7:0] in;

wire [7:0] out;

wire done;

wire error;


uart uut (

.clk(clk),
.rst(rst),
.start1(start1),

.in(in),
.out(out),

.done(done),
.error(error)

);


always #10 clk = ~clk;


initial
begin

clk = 0;

rst = 1;

start1 = 0;

in = 8'h00;


#100;

rst = 0;


#100;


in = 8'hA5;

start1 = 1;

#20;

start1 = 0;


#2000000;


in = 8'h3C;

start1 = 1;

#20;

start1 = 0;


#2000000;


$stop;

end


initial
begin

$monitor("time=%0t done=%b error=%b out=%h", $time, done, error, out);

end

endmodule