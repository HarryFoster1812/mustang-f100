// (C) 2001-2025 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License Subscription 
// Agreement, Altera IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


// synthesis translate_off
`timescale 1ns / 1ps
// synthesis translate_on
module altpciexpav128_fifo

#(
   parameter FIFO_DEPTH = 3,
   parameter DATA_WIDTH = 144
  )

  (
    // global signals
    input                         clk,
    input                         rstn,
    input                         srst,
    input                         wrreq,
    input                         rdreq,
    input  [DATA_WIDTH-1:0]       data,  
    output [DATA_WIDTH-1:0]       q,
    output reg [3:0]              fifo_count

   );
   
   
   reg  [DATA_WIDTH-1:0]          fifo_reg[FIFO_DEPTH-1:0];
   wire [FIFO_DEPTH-1:0]          fifo_wrreq;  
   
// fifo word counter
 always @(posedge clk or negedge rstn)
    begin
      if(~rstn)
        fifo_count <= 4'h0;
      else if (srst)
            fifo_count <= 4'h0;
         else if (rdreq & ~wrreq)
            fifo_count <= fifo_count - 1'b1;
         else if(~rdreq & wrreq)
            fifo_count <= fifo_count + 1'b1;
    end
    

generate
  genvar i;
  for(i=0; i< FIFO_DEPTH -1; i=i+1)
    begin: register_array
    
       assign fifo_wrreq[i] = wrreq & (fifo_count == i | (fifo_count == i + 1 & rdreq)) ;
       always @(posedge clk or negedge rstn)
         begin
           if(~rstn)
             fifo_reg[i] <= {DATA_WIDTH{1'b0}};
           else if (srst)
             fifo_reg[i] <= {DATA_WIDTH{1'b0}};
           else if(fifo_wrreq[i])
             fifo_reg[i] <= data;
           else if(rdreq)
             fifo_reg[i] <= fifo_reg[i+1];
         end
       end
  endgenerate
  
  
/// the last register
 assign fifo_wrreq[FIFO_DEPTH-1] = wrreq & (fifo_count == FIFO_DEPTH - 1 | (fifo_count == FIFO_DEPTH & rdreq)) ;    
 
 always @(posedge clk or negedge rstn)
  begin
    if(~rstn)
      fifo_reg[FIFO_DEPTH-1] <= {DATA_WIDTH{1'b0}};
    else if (srst)
       fifo_reg[FIFO_DEPTH-1] <= {DATA_WIDTH{1'b0}};
    else if(fifo_wrreq[FIFO_DEPTH-1])
      fifo_reg[FIFO_DEPTH-1] <= data;
  end
  
  
assign q = fifo_reg[0];
  
endmodule




   
  
   
   
   
   
   
   
   
   
   
   
   
   
   
   
       
    
    
    
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "zMaLioqgxJSNXZU12uU6wpFkfKOfDKtf6fhmwJlerDUpiKTxHGGFNSjWJHWBUhyyoXaI+afBaRszIyJ6iJHRucsdmEAz6kHsygeg2wHoEWKgV2ro+7rvpxdPtBHOBSQN5nCBptIjV+SdiMS+95GmwLwsKcVyDC3L69hBJjbtgQSdLrn1GtA90jFvNVOMGnU08C6g/cyViUEtK/xyXWWE/w6NdgNOqORbYVWvNDAb1x81ibf0Y8+cuVUDHZ9cTfGVOD1Pr01JBmYOJ1uNd6AXiJXCk4HM9+gg4B9e9hF/Nivl4Rkm51MgkIra+khSIxd879tXnsGwspCZa5CenXHiM0N+CVf5ilqV8SuExbEVAIfH/dIj1zLA777WaSjvLCt7I/652nICMI7IXGjxVNQ7HwQ0AUTLdCp9Dawkp03L8BCJx/p3li0tljrAi66K7NT4yVQIyfg9Y6Z0gN9cFFQntPGDKA0srOUhgrTFl3LqV5B5M+X+wnO4AjgD5zjBedDo4T8S8v5m38qoPwoRbZmdlqKBaqbOxWvCh1W7iPCR9tXEEvaTYC6fYZxgrRsGr0a2k6R5shlDaL7EKb3LaoHCxMALeWPY8J/Z1Rlu4BFsRLfuBpTqpu2ahEhEek7MwlaWKa0aD/+/FqNVy+Yhllp/XvDTCFfGTlSUioeLKyh3kWOAptiRFiuvrqGuIED6cwBcb3FUSXkIcnYFCTntkxMrOMsRDbWhOzvHdbcxPkO2VczGSYraYlciWQ2jKlGHBFsEfPWiccX1zTCp89Nv8hhtk8ZQopKrFZnX/FNA3rUrZCoVDM5JNCxWzDlwJhE+6FsvOxAde2s+nJvcv8eaX8SuYppafNNLVxtXFwrUAzM7CwE1L8w1C6SeDZnmUz8TUtunYTvCn2fejNLCnraGGTnAjC0v12DSIldsMeyRCbxwJ/iJ/dZiQoDKEfmTD0gM0DD7MQucaanNz9sS5ZzYoSdJn8GTqnAVkPcA3+tPxzhbwmA635fy1+O/voPv+RtthBsB"
`endif