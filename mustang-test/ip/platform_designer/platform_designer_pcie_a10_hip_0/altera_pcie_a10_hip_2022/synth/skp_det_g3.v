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


module skp_det_g3 (
   input [31:0] rxdata,
   input rxstartblock,
   input [1:0] rxsynchdr,
   input rxvalid,
   input rxdatavalid,
   input rate_g3,
   input core_clk,
   input core_rst_n,

   output reg skp_pat_det_g3_ps //pulse stretched SKP pattern detect indicator
);

wire skp_pat_det_g3_sb;
wire skp_pat_det_g3_d;
wire skp_end_det_g3;
wire false_skp_det;

reg [1:0]  skp_pat_det_g3;
//reg skp_pat_det_g3_ps;
reg skp_pat_det_g3_sb_dly;
reg skp_pat_det_g3_d_dly;

reg [1:0] rxsynchdr_ext;

//detect Arria 10 Gen3 block aligner SKP error pattern. SKP pattern detected during data block
assign skp_pat_det_g3_sb = ((rxdata[31:0] == 32'haaaa_aaaa) & rxstartblock & (rxsynchdr[1:0] == 2'b10) & rxvalid); //Detect start of SKP in scrambled data when syn header is datablk 
assign skp_pat_det_g3_d  = ((rxdata[31:0] == 32'haaaa_aaaa) & (rxsynchdr_ext[1:0] == 2'b10) & rxvalid & rxdatavalid); //Detect next cycle of scrambled data looking like a SKP
assign skp_end_det_g3    = (rxdata[7:0] == 8'he1) & (rxsynchdr_ext[1:0] == 2'b10) & rxvalid & rxdatavalid;

//assign false_skp_det = ~(k_g3_skp_det_dis) & (skp_pat_det_g3_sb_dly & skp_pat_det_g3_d) | (skp_pat_det_g3_d_dly & skp_end_det_g3); //first two cycles of a 32-bit SKP OS detected in a datablock
//assign false_skp_det = (skp_pat_det_g3_sb_dly & skp_pat_det_g3_d) | (skp_pat_det_g3_d_dly & skp_end_det_g3); //first two cycles of a 32-bit SKP OS detected in a datablock
assign false_skp_det = (skp_pat_det_g3_sb_dly & skp_pat_det_g3_d) | (skp_pat_det_g3_sb_dly & skp_end_det_g3); //first two cycles of a 32-bit SKP OS detected in a datablock

always @ (negedge core_clk or negedge core_rst_n) begin
   if(!core_rst_n) begin
      skp_pat_det_g3[1:0]     <= 2'b00;
      skp_pat_det_g3_ps       <= 1'b0;
      skp_pat_det_g3_sb_dly   <= 1'b0;
      skp_pat_det_g3_d_dly    <= 1'b0;
	  rxsynchdr_ext			  <= 2'b00;
   end   
   else begin         
      skp_pat_det_g3_sb_dly   <= rxvalid ? skp_pat_det_g3_sb : skp_pat_det_g3_sb_dly;
      skp_pat_det_g3_d_dly    <= skp_pat_det_g3_d;
      skp_pat_det_g3[1:0]     <= {skp_pat_det_g3[0], false_skp_det};
      skp_pat_det_g3_ps       <= (skp_pat_det_g3[1] | skp_pat_det_g3[0] | false_skp_det ); //pulse stretch output for 3 cycles (6ns worst case @ 500MHz)
	  rxsynchdr_ext[1:0]	  <= (rxstartblock==1'b1) ? rxsynchdr[1:0] : rxsynchdr_ext[1:0];
   end
end

endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "fCCgj0brCRH1N5HpDu2eHOhloh9APxnrgLgiczXsCskh7VEjVDbQCbP3/CxaLnaQfubu5Kj5zVbyzJRAr2i26KZVH4bUh6GIe49EUMrib6GQHkftwJUDMoQjzsVMOvu2flPsnjjVNY4865pjtUsCoY9s7ktj02ebyrWYr9IXgAhnraEtarrlLh6bV4DR0TcuJ7JFPJR3nnS3fInOc01sl6fWxh6QB/HtlP9j4AFJ4Y91uj8BTwWHsoN6rQgR3sRR+7mkaNDNDDeTfb2EUkWq6RKGJ1IXnJOKJOrSuN9Y/woYpZ5V2GTdcVxF95AirSaIAOHpZfLcwVJWpZ5ySMtL7jCjfEljM5xwHVMeOt+nSE0fnPYe3joS9Q1Ig6voknRMzZ3waUd4x0paU/AsHoDMLjeyVfKovZgZoTd6ZStTkmlEWIZGSBYICBzTUddh9pzJ4bUDxVHrTWncvXjpQxJQiKWCy4X1m3nU1f+6V9CMEmh41rlkHnXH/f2+qEeV5aBSRylIIzps2bTnn/QsvgVIZOb4ozPKAPAogGcsW8ipzipn7xp3O6MjwmJwyZEKqX48RkL9eJ/UjMt5Ow05r5+xWAIqRvHlFmxtmkwy2FxuzePE/rVfnkiowA+qkj9s4H+GXB4vLCA0mAiOy9eoMKbG+uKSYXTZ7tnIwIRlD4qZTX6LcJVmWPXFz6srMnViT2Ja4TqQ6i2jN8nB3EdgvOOjfDQwZzIJNodUFjzO7a6bKQnvUJlTX01XEtJKQvBzDy2ykBXmk1xJTwL3COcVo+8hkSgBqewhV2bfxejCGJFp9fWBEHe0tN1NUTnhvXLOsavyrWpXAbnEVxPtc6BIdsC76NKHrWGX4LXBfMxBLHoEJDNEUgPG20eVVPl9QvAjdw/rkMT+liBsneJz6qN1pyme8q81LFtv+U1DUZGJspsnxpgEo+A/Xln/DtJ0+o+jp5+TJQaytVAC1e9IXnf1VODkadmt8fm/NfFFwUQ3Rh2fDBgda9eSfrBN5gumLO2FL558"
`endif