// Frequency Scaling
/*
Instructions
-------------------
Students are not allowed to make any changes in the Module declaration.
This file is used to design a module which will scale down the 50MHz Clock Frequency to clk_5MHz

Recommended Quartus Version : 20.1
The submitted project file must be 20.1 compatible as the evaluation will be done on Quartus Prime Lite 20.1.

Warning: The error due to compatibility will not be entertained.
-------------------
*/

//Frequency Scaling
//Inputs : clk_50MHz
//Output : 5MHz


module frequency_scaling (
    input clk_50MHz,
    input reset_n,
    output reg clk_5MHz
);

//////////////////DO NOT MAKE ANY CHANGES ABOVE THIS LINE //////////////////
//#Team ID:eYRC#2633
//#Theme: Logic Quest
//#Author List: Tamanna Kumari, Priyanshu Singh, Pranjal Singh, Amlan Mishra
//#Filename: frequency_scaling.v
//#Global Variables: count
reg[2:0] count=3'd4; //Declared counter for scaling down 50MHz to 5MHz
always@(posedge(clk_50MHz) or negedge(reset_n))
begin
// Purpose: To check positive edge of clk_500MHz and verify reset_n
if(~reset_n) begin   //Confirming reset
clk_5MHz<=0;         //If Reset is low then clk_5MHz also low
count<=3'd4;         //Counter value will also be reset.
end
else begin
if(count==3'd4) //Comparing previous clock edge value of counter with 4 instead of comparing current value of counter with 5.
begin
clk_5MHz<=~(clk_5MHz);  //Half period of clk_5MHz ends here.
count<=3'd0;            //Counter value reset.
end
else
begin
count<=count+1'b1; //Counter updated.
end


//On every 5 positive edges of input, output completes half of it's period, meansit takes 10 positive edges or 10 periods of input for completion of 1 period of output. Hence time period of output is 10 times of input which means frequency of output is 1/10 of input which is (50 MHz)/10=5 MHz


end




end


/*
 add your code here 
 */

//////////////////DO NOT MAKE ANY CHANGES BELOW THIS LINE //////////////////

endmodule

