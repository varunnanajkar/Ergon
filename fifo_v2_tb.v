//////////////////////////////////////
//FIFO Synchronous Test bench
//14thDec26
//Adapted from Chip Verify
/////////////////////////////////////
//
//

`timescale 1ns/1ns

module tb;
  

   parameter DATA_WIDTH = 16 ;
   parameter DEPTH = 8;

   reg clk;
   reg rst;
   reg wr_en;
   reg rd_en;
   reg [DATA_WIDTH-1:0]data_in;
   reg [DATA_WIDTH-1:0]read_data;
   wire [DATA_WIDTH-1:0]data_out;
   wire full;
   wire empty;
   integer i;
   integer j;

   always #10 clk = ~clk;
   //reg dut.rd_ptr = 4'b0;
   //reg dut.wr_ptr = 4'b0;


 fifo_synchronous dut(
	 .rst                    (rst),
	 .clk                    (clk),
         .rd_en                  (rd_en),
	 .wr_en                  (wr_en),
	 .data_in                (data_in),
	 .full                   (full),
	 .empty                  (empty),
	 .data_out               (data_out)
	);

reg [15:0] rdata;


initial begin
   clk = 0;
   rst = 1;
   wr_en = 0;
   rd_en = 0;
   dut.wr_ptr=4'b0;
   dut.rd_ptr=4'b0;


   $timeformat(-9, 0, " ns", 8);

   repeat(2) @(negedge clk);
      
   rst = 0; 


//Waveform Code
//
//
	$dumpfile("dump.vcd");
	$dumpvars(0 , tb);

// Write Logic
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
 
       $display("----------------------------------------------------------------------------------------------------------------------------------------------------------");
       $display("  %10s | %10s  | %10s  | %10s  | %10s | %10s  |  %10s|  %10s |  %10s|  %10s ", "Time","Index","Wen","Ren","Data_IN","Rst","Full","Empty","Wptr","Rptr"); 
       $display("----------------------------------------------------------------------------------------------------------------------------------------------------------");

   for(j = 0; j <= 8; j = j + 1) begin

       //  @(posedge clk);
         wr_en = 1;
         data_in = $random;

//@(negedge clk);

       $strobe(" %10t  |  %10d |  %10d |  %10d | %10h |  %10b | %10b | %10b  | %10d | %10d  ", $time , j, wr_en, rd_en,  data_in , rst , full , empty, dut.wr_ptr[2:0] , dut.rd_ptr[2:0] );
         @(posedge clk);
	 //Strobe works here not Display why?
   end
 
  @(negedge clk); 
     wr_en = 0;
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
$display( "%0b  %0b",dut.wr_ptr,  dut.rd_ptr);
// Read Logic
       $display("----------------------------------------------------------------------------------------------------------------------------------------------------------");
       $display("  %10s | %10s  | %10s  | %10s  | %10s | %10s  |  %10s|  %10s |  %10s|  %10s ", "Time","Index","Wen","Ren","Data_Out","Rst","Full","Empty","Wptr","Rptr"); 
       $display("----------------------------------------------------------------------------------------------------------------------------------------------------------");

  for(i = 0; i<=8 ; i = i + 1) begin
   //$display("%3b %3b",dut.rd_ptr[2:0],dut.wr_ptr[2:0]);


   // @(posedge clk);
     rd_en = 1;
     rdata = data_out;
    $strobe(" %10t  |  %10d |  %10d |  %10d | %10h |  %10b | %10b | %10b  | %10d | %10d  ", $time ,i , wr_en, rd_en,  data_out , rst , full , empty, dut.wr_ptr[2:0] , dut.rd_ptr[2:0] );
    @(posedge clk);


   end

  @(negedge clk);
    rd_en = 0;

#50;
$finish;

end

endmodule







//NOT able to read the first value,
//pointers do not remeber there position after the operation
//




