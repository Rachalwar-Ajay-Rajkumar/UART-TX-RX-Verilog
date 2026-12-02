module uart #(parameter data_width = 8) ( clk, rst, start1, in, out, done, error );

input clk, rst, start1;

input [data_width-1:0] in;

output [data_width-1:0] out;

output done, error;


wire tx_wire;

wire tx_busy;

wire tx_done;


txr #(data_width) transmitter (

.in(in),
.clk(clk),
.rst(rst),
.start1(start1),

.tx_busy(tx_busy),
.tx_done(tx_done),

.tx(tx_wire)

);


rxr #(data_width) receiver (

.clk(clk),
.rst(rst),

.done(done),
.error(error),

.rx(tx_wire),

.out(out)

);

endmodule