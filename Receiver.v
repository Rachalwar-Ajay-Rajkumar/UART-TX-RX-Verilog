module rxr #(parameter data_width = 8) ( clk, rst, done, error, rx, out );

input clk, rst, rx;

output reg done, error;

output reg [data_width-1:0] out;


reg [14:0] counter;

reg [$clog2(data_width):0] count;

reg [3:0] sample;

reg [data_width-1:0] shift_reg;

reg [1:0] state;

reg tick, ticky;

reg rx1, rx2;

reg sample_rst;


localparam idle = 2'b00;
localparam start = 2'b01;
localparam data = 2'b10;
localparam stop = 2'b11;


// synchronizer

always @(posedge clk or posedge rst)
begin

if(rst)
begin
rx1 <= 1;
rx2 <= 1;
end

else
begin
rx1 <= rx;
rx2 <= rx1;
end

end


wire rx3;

assign rx3 = rx2;


// 16x baud generator

always @(posedge clk or posedge rst)
begin

if(rst)
begin
counter <= 0;
tick <= 0;
end

else
begin

if(counter == 15'd325)
begin
counter <= 0;
tick <= 1;
end

else
begin
counter <= counter + 1;
tick <= 0;
end

end

end


// sample counter

always @(posedge clk or posedge rst)
begin

if(rst)
begin
sample <= 0;
ticky <= 0;
end

else
begin

if(sample_rst)
begin
sample <= 0;
ticky <= 0;
end

else if(tick)
begin

sample <= sample + 1;

if(sample == 4'd7)
ticky <= 1;

else
ticky <= 0;

end

else
begin
ticky <= 0;
end

end

end


// fsm

always @(posedge clk or posedge rst)
begin

if(rst)
begin

state <= idle;

count <= 0;

shift_reg <= 0;

done <= 0;

error <= 0;

out <= 0;

sample_rst <= 0;

end

else
begin

sample_rst <= 0;

done <= 0;

case(state)

idle:
begin

error <= 0;

count <= 0;

if(rx3 == 0)
begin
sample_rst <= 1;
state <= start;
end

end


start:
begin

if(ticky)
begin

if(rx3 == 0)
state <= data;

else
state <= idle;

end

end


data:
begin

if(ticky)
begin

shift_reg <= {rx3, shift_reg[data_width-1:1]};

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

if(ticky)
begin

if(rx3 == 1)
begin

done <= 1;

error <= 0;

out <= shift_reg;

end

else
begin
error <= 1;
end

state <= idle;

end

end


default:
state <= idle;

endcase

end

end

endmodule