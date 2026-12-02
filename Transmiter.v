module txr #(parameter data_width = 8) ( in, clk, rst, start1, tx_busy, tx_done, tx );

input [data_width-1:0] in;

input clk, rst, start1;

output reg tx_busy, tx_done, tx;


reg [data_width-1:0] shift_reg;

reg [14:0] bitcounter;

reg tick;

reg [$clog2(data_width):0] count;

reg [1:0] state;


localparam idle = 2'b00;
localparam start = 2'b01;
localparam data = 2'b10;
localparam stop = 2'b11;


// baud generator

always @(posedge clk or posedge rst)
begin

if(rst)
begin
bitcounter <= 0;
tick <= 0;
end

else
begin

if(bitcounter == 15'd5215)
begin
bitcounter <= 0;
tick <= 1;
end

else
begin
bitcounter <= bitcounter + 1;
tick <= 0;
end

end

end


// fsm

always @(posedge clk or posedge rst)
begin

if(rst)
begin

state <= idle;

tx <= 1;

tx_busy <= 0;

tx_done <= 0;

count <= 0;

shift_reg <= 0;

end

else
begin

tx_done <= 0;

case(state)

idle:
begin

tx <= 1;

tx_busy <= 0;

if(start1)
begin

shift_reg <= in;

count <= 0;

tx_busy <= 1;

state <= start;

end

end


start:
begin

if(tick)
begin
tx <= 0;
state <= data;
end

end


data:
begin

if(tick)
begin

tx <= shift_reg[0];

shift_reg <= shift_reg >> 1;

if(count == data_width-1)
begin
count <= 0;
state <= stop;
end

else
begin
count <= count + 1;
end

end

end


stop:
begin

if(tick)
begin

tx <= 1;

tx_busy <= 0;

tx_done <= 1;

state <= idle;

end

end


default:
state <= idle;

endcase

end

end

endmodule