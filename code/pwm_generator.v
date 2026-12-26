// PWM Generator
/*
Instructions
-------------------
Students are not allowed to make any changes in the Module declaration.
This file is used to design a module which will scale down the clk_5MHz Clock Frequency to 500Hz and perform Pulse Width Modulation on it.

Recommended Quartus Version : 20.1
The submitted project file must be 20.1 compatible as the evaluation will be done on Quartus Prime Lite 20.1.

Warning: The error due to compatibility will not be entertained.
-------------------
*/

//PWM Generator
//Inputs : clk_5MHz, pulse_width
//Output : clk_500Hz, pwm_signal

module pwm_generator(
    input clk_5MHz,
    input reset_n,
    input [4:0] pulse_width,
    output reg clk_500Hz, pwm_signal
);

//////////////////DO NOT MAKE ANY CHANGES ABOVE THIS LINE //////////////////
//#Team ID:eYRC#2633
//#Theme: Logic Quest
//#Author List: Tamanna Kumari, Priyanshu Singh, Pranjal Singh, Amlan Mishra
//#Filename: pwm_generator.v
//#Global Variables: count1, count2, countcomp, clk_10KHz

reg[12:0] count1=13'd4999; // Declared counter to scale down 5 MHz to 500 Hz.
reg[7:0] count2=8'd249;  //Declared counter to scale down 5 MHz to 10 KHz.
reg [4:0] countcomp=5'b00000; //Declared comparision counter to compare for generating pwm signal from 10 KHz.
reg clk_10KHz; //Declared clk_10KHz to store waveform of frequency 10KHz which will be used to generate pwm signal
initial
begin
//Intial values of every waveform
clk_500Hz<=0;  
pwm_signal<=0;
clk_10KHz<=0;
end
always@(posedge(clk_5MHz) or negedge(reset_n))
begin
if(~reset_n)   //reset verified
begin
clk_10KHz<=0;    //clk_10KHz reset
clk_500Hz<=0;     //clk_500Hz reset
count1<=13'd4999;  //counter1 reset
count2<=8'd249;      //counter2 reset
end
else
begin
if(count1==13'd4999)      //Half period completion checked for clk_500Hz
begin
clk_500Hz<=~clk_500Hz;
count1<=13'd0;           //counter1 reset
end
else
begin
count1<=count1+1'b1;     //counter1 updated
end
if(count2==8'd249)      //Half period competion checked for clk_10KHz
begin
clk_10KHz<=~clk_10KHz;
count2<=8'd0;            //counter2 reset
end
else
begin
count2<=count2+1'b1;    //counter2 updated
end
end
end


always@(posedge(clk_10KHz) or negedge(reset_n))
begin
if(~reset_n) //reset verified  
begin
pwm_signal<=0; 
countcomp<=5'b00000;  // counter for comparision reset
end
else begin
if(countcomp==5'b10011)   
begin
countcomp<=5'b00000;  // counter for comparision reset after 20 clock pulses
end
else begin
countcomp<=countcomp+5'b00001;
end
if(countcomp<pulse_width) //counter compared
begin
pwm_signal<=1;
end
else
begin
pwm_signal<=0;
end
end
end

//Same approach as generating 5 MHz from 50 MHz used for generating 500 Hz and 10 KHz from 5 MHz. 10 KHz was used to generate pwm signal of time period fo 2 ms. 20  positive edges of 10 KHz takes 2 ms which ois the desired time period of pwm signal. Comparision counter was increased by 1 at every positive edge of 10 KHz and was reset to 0 after completing 20 pulses. Whenever comparision counter was less than the pulse width, pwm signal remained high and it remained low at all other times. Reset was verified for every output signal. Counter1 was used for generating clk_500Hz, counter2 was used for generating clk_10KHz and countcomp was used for PWM signal

/*
 add your code here 
 */
 
//////////////////DO NOT MAKE ANY CHANGES BELOW THIS LINE//////////////////

endmodule

