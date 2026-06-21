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


// Module: alt_xcvr_resync
//
// Description:
//  A general purpose resynchronization module.
//  
//  Parameters:
//    SYNC_CHAIN_LENGTH
//      - Specifies the length of the synchronizer chain for metastability
//        retiming.
//    WIDTH
//      - Specifies the number of bits you want to synchronize. Controls the width of the
//        d and q ports.
//    SLOW_CLOCK - USE WITH CAUTION. 
//      - Leaving this setting at its default will create a standard resynch circuit that
//        merely passes the input data through a chain of flip-flops. This setting assumes
//        that the input data has a pulse width longer than one clock cycle sufficient to
//        satisfy setup and hold requirements on at least one clock edge.
//      - By setting this to 1 (USE CAUTION) you are creating an asynchronous
//        circuit that will capture the input data regardless of the pulse width and 
//        its relationship to the clock. However it is more difficult to apply static
//        timing constraints as it ties the data input to the clock input of the flop.
//        This implementation assumes the data rate is slow enough
//    INIT_VALUE
//      - Specifies the initial values of the synchronization registers.
//
// Apply embedded false path timing constraint
(* altera_attribute  = "-name SDC_STATEMENT \"set regs [get_registers -nowarn *alt_xcvr_resync*sync_r[0]]; if {[llength [query_collection -report -all $regs]] > 0} {set_false_path -to $regs}\"" *)

`timescale 1ps/1ps 

module alt_xcvr_resync #(
    parameter SYNC_CHAIN_LENGTH = 2,  // Number of flip-flops for retiming. Must be >1
    parameter WIDTH             = 1,  // Number of bits to resync
    parameter SLOW_CLOCK        = 0,  // See description above
    parameter INIT_VALUE        = 0
  ) (
  input   wire              clk,
  input   wire              reset,
  input   wire  [WIDTH-1:0] d,
  output  wire  [WIDTH-1:0] q
  );

localparam  INT_LEN       = (SYNC_CHAIN_LENGTH > 1) ? SYNC_CHAIN_LENGTH : 2;
localparam  [INT_LEN-1:0] L_INIT_VALUE = (INIT_VALUE == 1) ? {INT_LEN{1'b1}} : {INT_LEN{1'b0}};

genvar ig;

// Generate a synchronizer chain for each bit
generate for(ig=0;ig<WIDTH;ig=ig+1) begin : resync_chains
    wire                d_in;   // Input to sychronization chain.
    (* altera_attribute  = "disable_da_rule=D103" *)
    reg   [INT_LEN-1:0] sync_r = L_INIT_VALUE;

    assign  q[ig]   = sync_r[INT_LEN-1]; // Output signal

    always @(posedge clk or posedge reset)
      if(reset)
        sync_r  <= L_INIT_VALUE;
      else
        sync_r  <= {sync_r[INT_LEN-2:0],d_in};

    // Generate asynchronous capture circuit if specified.
    if(SLOW_CLOCK == 0) begin
      assign  d_in = d[ig];
    end else begin
      wire  d_clk;
      reg   d_r = L_INIT_VALUE[0];
      wire  clr_n;

      assign  d_clk = d[ig];
      assign  d_in  = d_r;
      assign  clr_n = ~q[ig] | d_clk; // Clear when output is logic 1 and input is logic 0

      // Asynchronously latch the input signal.
      always @(posedge d_clk or negedge clr_n)
        if(!clr_n)      d_r <= 1'b0;
        else if(d_clk)  d_r <= 1'b1;
    end // SLOW_CLOCK
  end // for loop
endgenerate

endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "OoAK/OeD95saBag21wKbeOniK5lEsQV6CatpWImROaWrlt7d15+KOarjcKQpv+HI8kcWytjaBC1VUJCBhd7987LSQ3urljI+5YO8iHfomaCmQJ4kK56GwRk+aDY40PsambvEKgYkWcrFzN/EaTzhT9IzofBnfockd1MjdPbY2AU/ZXatGbP0AWc4hj6P/DceEGF1i/VH3mGhZf/HWeBKXZKA+m8w3VqgDmjlnateFAaLC8Uh10YmBG4JQdv9GO3IGwnTpSdb0y1Ny95iQd/YH7sytLG5QwqJ52aI8pYRpJBf1voFoe8aa+JYi+RjOjFm9EBOM52gTPt5RCw7NPIBinJSddJ+YcF6b4CQBsBUaIaTvhQZs9fyM2jKOIgmjnzPzrN9TOBKg2mFRYvifNfoeoONE6qJYno+o7js8C+0ZfsGfRtXXA38dydwPoaYnXwF/TtaPIlj2TzNw3jjtZpXZCujo4SUDE1SWGEOi5lEBoIRcGCaQF/06ICCF1kjhXHkk/N1sW9bxsQpNY1ubZBuiQw7+madTqR6SPja7uSsZPapUEi74LGUXMVIbpOpLj0kg8sCkhtvNahf3yMcqA0TehoP5WakK1Saavw/JrA8R9Fpds2cymD74MDjoyfqM8AEAnQiwQ+d3n3/z7MnnD6VEAoxIE3NXEDIATOOTvvRwLgKND9lFXhfoRuYIWgvXi3TNNhvMw9KDZVt/8mXfHWqIxukyu5WQcSO5zfUvTGRC6QJ1FVBq7R4REl0XTeGfM/iOMexX7vm7hNct8fNoHn5zGc5CpgY+bgm38GqnJUGUp+fb46EOIvGOiZTxl0ym0gYDYvdRumWKoFc565fkRi2M611C7YNN7MV6B/NcSUD2P2VrdIF0nz4+qRvro5yA6/4Yrt3CEXuufXQyV8mgL3l3U5I9BXYmy78DIowDMFlWEByqQHDLIvHqBEe4U8rhr8fh4QlnOSofyihfbpHtFySAkMIloP1s3iKKvqRLv4GvuKfFlFO3akkJSnunZ+YOllU"
`endif