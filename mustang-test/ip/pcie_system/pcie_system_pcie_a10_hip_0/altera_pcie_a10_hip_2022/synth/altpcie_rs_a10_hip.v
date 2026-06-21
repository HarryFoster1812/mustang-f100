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


// Complementary HIP reset logic (hiprst) used along with the
// HIP hard reset controller
//
// synthesis translate_off
`timescale 1ns / 1ps
// synthesis translate_on
module altpcie_rs_a10_hip (
   input          pld_clk,
   input          dlup_exit,
   input          hotrst_exit,
   input          l2_exit,
   input          npor_core,
   input   [4: 0] ltssm,

   output reg     hiprst
);

localparam [4:0] LTSSM_POL          = 5'b00010;
localparam [4:0] LTSSM_CPL          = 5'b00011;
localparam [4:0] LTSSM_DET          = 5'b00000;
localparam [4:0] LTSSM_RCV          = 5'b01100;
localparam [4:0] LTSSM_DIS          = 5'b10000;
localparam [4:0] LTSSM_DETA         = 5'b00001;
localparam [4:0] LTSSM_DETQ         = 5'b00000;

reg         hiprst_r;
wire        npor_sync   ;
reg         dlup_exit_r;
reg         exits_r;
reg         hotrst_exit_r;
reg         l2_exit_r;
reg [4: 0]  rsnt_cntn;
reg [4: 0]  ltssm_r;
reg [4: 0]  ltssm_rr;

   //reset Synchronizer

   altpcie_reset_delay_sync #(
      .ACTIVE_RESET           (0),
      .WIDTH_RST              (1),
      .NODENAME               ("npor_sync_altpcie_reset_delay_sync_altpcie_rs_a10_hip"),
      .LOCK_TIME_CNT_WIDTH    (1)
   ) npor_sync_altpcie_reset_delay_sync_altpcie_rs_a10_hip(
      .clk         (pld_clk),
      .async_rst   (npor_core),
      .sync_rst    (npor_sync)
   );

  //Reset delay
   always @(posedge pld_clk or negedge npor_sync) begin
      if (npor_sync == 1'b0) begin
         rsnt_cntn <= 5'h0;
      end
      else if (exits_r == 1'b1) begin
         rsnt_cntn <= 5'd10;
      end
      else if (rsnt_cntn != 5'd20) begin
         rsnt_cntn <= rsnt_cntn + 5'h1;
      end
   end


  //sync and config reset
   always @(posedge pld_clk or negedge npor_sync) begin
      if (npor_sync == 1'b0) begin
          hiprst_r <= 1'b1;
      end
      else begin
         if (exits_r == 1'b1) begin
             hiprst_r <= 1'b1;
         end
         else if (rsnt_cntn == 5'd20) begin
             hiprst_r <= 1'b0;
         end
      end
   end

   always @(posedge pld_clk or negedge npor_sync) begin
      if (npor_sync == 1'b0) begin
         dlup_exit_r    <= 1'b1;
         hotrst_exit_r  <= 1'b1;
         l2_exit_r      <= 1'b1;
         exits_r        <= 1'b0;
         hiprst         <= 1'b1;
         ltssm_r        <= LTSSM_DETQ;
         ltssm_rr       <= LTSSM_DETQ;
      end
      else begin
         ltssm_r        <= ltssm;
         ltssm_rr       <= ltssm_r;
         hiprst         <= hiprst_r;
         dlup_exit_r    <= dlup_exit;
         hotrst_exit_r  <= hotrst_exit;
         l2_exit_r      <= l2_exit;

         exits_r <= ((l2_exit_r == 1'b0)||(hotrst_exit_r == 1'b0)||(dlup_exit_r == 1'b0)||(ltssm_r == LTSSM_DIS))?1'b1:1'b0;
      end
   end

endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "fCCgj0brCRH1N5HpDu2eHOhloh9APxnrgLgiczXsCskh7VEjVDbQCbP3/CxaLnaQfubu5Kj5zVbyzJRAr2i26KZVH4bUh6GIe49EUMrib6GQHkftwJUDMoQjzsVMOvu2flPsnjjVNY4865pjtUsCoY9s7ktj02ebyrWYr9IXgAhnraEtarrlLh6bV4DR0TcuJ7JFPJR3nnS3fInOc01sl6fWxh6QB/HtlP9j4AFJ4Y86u+5GxiishZjIKaXx/ELoemzVn/9kLFOt4Gb7sqY1XjoI5YYHEx7eb+VwmlJDDgCthIufwkTs1PmtaAWeRTbdAgIL/ia2LS7K5RbB+cdFjdd/d/n1Svekq9RbJCqClRZDTQytz/0pFjAZYV6HF5NGaGYyHHaOCFk0bP0muo690WzxsjFCxbcOW+buq97zEdv690xdOoKiD06KzTLYhGOfACjzewCsEbhx6WZXAsWgMg3b4E8NSjfrLCOme3PeVNaxJvlv3i9SCrwG26S8NeDQag1wwzlqH+ODN96NovK2F/uihbqdyPBKH+6VbA9xIOlq7cWBffknaf7aP/j4agiR6CPle0o4SW89HEJfLCNowHQ24pAppjD0f7GNBwYETNpNs8SpzWXcUYPpHWV1lL5Bb/6sBPmLJsIw4hta5At6da39XnLVmw9Mbjm65g18zaw1MOZX2B54l/772Zo68uGeYoFtzgDMSCRvkvmvyOall9pVA3QtymYCKY+YYiW/TbFMg6oud0dhw6G+HwlZLWIHfQypIHYnADCm8xT3LTgS2UrtBWcK5wW0WpWHSlN72R80jY2W/2rndGt7efX39PzkOSMgOFTmNFPE8/iZ7L53LuCrzJGN8EIgu1KblOb8eUUrI9lttRyuRGE06g4+zLpCn2xON2myZ89unXsfVfQE9kC/bB29Gd1Wo5WcuvKTpSZEe8lhlubWbqVPKhae6o4tAdyOmPc8AMwlI3hrldZZbOUjA9eZCnqNCN8fzznxYi1pbU4+JYkSHPYtdGaHPCNw"
`endif