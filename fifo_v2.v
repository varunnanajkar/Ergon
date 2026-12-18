/////////////////////////////////////////////
//FIFO-Synchronous FIFO BUFFER
//14thDec26
//Adapted From-Chip Verify Synchronous FIFO
/////////////////////////////////////////////



module fifo_synchronous#
(    parameter DATA_WIDTH = 16,
     parameter DEPTH = 8)

(data_out,full,empty,clk,rst,data_in,rd_en,wr_en);
 
   input clk;
   input rst;
   input wr_en;
   input rd_en;
   input [DATA_WIDTH-1:0] data_in;


   output full;       //Flags for 
   output empty;      //bounding the operations
   output [DATA_WIDTH-1:0] data_out; 

  reg [DATA_WIDTH-1:0] data_out;
  reg [$clog2(DEPTH):0] wr_ptr ;
  reg [$clog2(DEPTH):0] rd_ptr ;

  

  reg [DATA_WIDTH-1:0] FIFO [DEPTH-1:0];  //Memory Declaration

 

///////////////////////////////
//WRITE LOGIC
  always @ (posedge clk or posedge rst) begin
      

     if(rst) begin

       wr_ptr<= 4'b0;
       
      end

    else if(wr_en== 1'b1 && !full) begin
      
      FIFO[wr_ptr[2:0]]<= data_in;
      wr_ptr <= wr_ptr+ 4'b1;

    end

  end
            
///////////////////////////////
//READ LOGIC

  always @ (posedge clk or posedge rst) begin

     if(rst) begin

       rd_ptr <= 4'b0;
       
      end

    else if(rd_en== 1'b1 && !empty) begin
      
      data_out<= FIFO[rd_ptr[2:0]];
      rd_ptr <= rd_ptr+ 4'b1;

    end

  end

//BOUNDARY CONDITIONS 
        
assign empty= (rd_ptr == wr_ptr);
assign full= (rd_ptr[3] != wr_ptr[3]) && (rd_ptr[2:0] == wr_ptr[2:0]);

   
endmodule         




