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

module altpcie_reset_delay_sync #(
   parameter ACTIVE_RESET           = 0,
   parameter WIDTH_RST              = 1,
   parameter NODENAME               = "altpcie_reset_delay_sync",// Expecting Instance name
   parameter LOCK_TIME_CNT_WIDTH    = 1
) (
   input clk,
   input async_rst,
   output reg [WIDTH_RST-1:0] sync_rst /* synthesis preserve */
);

wire sync_rst_clk;
localparam SDC={"-name SDC_STATEMENT \"set_false_path -from [get_fanins -async *", NODENAME ,"*rs_meta\[*\]] -to [get_keepers *", NODENAME ,"*rs_meta\[*\]]\" "};


(* altera_attribute = SDC *)
reg [2:0] rs_meta = (ACTIVE_RESET==0)?3'b000:3'b111 /* synthesis preserve dont_replicate */;

// synthesis translate_off
initial begin
   sync_rst[WIDTH_RST-1:0]={WIDTH_RST{1'b0}};
   $display("INFO:         altpcie_reset_delay_sync::---------------------------------------------------------------------------------------------");
   $display("INFO:         altpcie_reset_delay_sync:: NODENAME is %s", NODENAME);
   $display("INFO:         altpcie_reset_delay_sync:: SDC is %s", SDC);
   rs_meta = (ACTIVE_RESET==0)?3'b000:3'b111;
end
// synthesis translate_on

always @(posedge clk) begin
   sync_rst[WIDTH_RST-1:0] <= {WIDTH_RST{sync_rst_clk}};
end

generate begin : g_rstsync
   if (ACTIVE_RESET==0) begin : g_rstsync
      always @(posedge clk or negedge async_rst) begin
         if (!async_rst) rs_meta <= 3'b000;
         else rs_meta <= {rs_meta[1:0],1'b1};
      end

      if (LOCK_TIME_CNT_WIDTH>1) begin : g_rstsync1
         wire ready_sync = rs_meta[2];
         reg [LOCK_TIME_CNT_WIDTH-1:0] cntr = {LOCK_TIME_CNT_WIDTH{1'b0}} /* synthesis preserve */;
         assign sync_rst_clk = cntr[LOCK_TIME_CNT_WIDTH-1];

         always @(posedge clk) begin
              sync_rst[WIDTH_RST-1:0] <= {WIDTH_RST{sync_rst_clk}};
         end
         always @(posedge clk or negedge ready_sync) begin
            if (!ready_sync) cntr <= {LOCK_TIME_CNT_WIDTH{1'b0}};
            else if (!sync_rst_clk) cntr <= cntr + 1'b1;
         end
      end
      else begin : g_rstsync2
         assign sync_rst_clk = rs_meta[2];
      end
   end

   else begin : g_rstsync3 // ACTIVE_RESET=1
      always @(posedge clk or posedge async_rst) begin
         if (async_rst) rs_meta <= 3'b111;
         else rs_meta <= {rs_meta[1:0],1'b0};
      end
      if (LOCK_TIME_CNT_WIDTH>1) begin : g_rstsync4
         wire ready_sync = rs_meta[2];
         wire sync_rst_clkn ;
         reg [LOCK_TIME_CNT_WIDTH-1:0] cntr = {LOCK_TIME_CNT_WIDTH{1'b0}} /* synthesis preserve */;
         assign sync_rst_clk=~sync_rst_clk;
         assign sync_rst_clkn = cntr[LOCK_TIME_CNT_WIDTH-1];
         always @(posedge clk or posedge ready_sync) begin
            if (ready_sync) cntr <= {LOCK_TIME_CNT_WIDTH{1'b0}};
            else if (!sync_rst_clkn) cntr <= cntr + 1'b1;
         end
      end
      else begin : g_rstsync5
         assign sync_rst_clk = rs_meta[2];
      end
   end
end
endgenerate

endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "fCCgj0brCRH1N5HpDu2eHOhloh9APxnrgLgiczXsCskh7VEjVDbQCbP3/CxaLnaQfubu5Kj5zVbyzJRAr2i26KZVH4bUh6GIe49EUMrib6GQHkftwJUDMoQjzsVMOvu2flPsnjjVNY4865pjtUsCoY9s7ktj02ebyrWYr9IXgAhnraEtarrlLh6bV4DR0TcuJ7JFPJR3nnS3fInOc01sl6fWxh6QB/HtlP9j4AFJ4Y+4ZgbTNvpuwa9b5NKVxc5z/3lE3i6WiR13rSVjDjNgy6WbluD35A2gKvSSqmkTTHm8KZXGYSZqk0xswgmzpI+ClgmvQAfcHkOUk2fm7IKB+ROrmOP3v54+REUN5IHBLTy4GbrSeR8zFKPQScr0/IVtL4bEUNRk4aRYFTXQ3UUhH47JyO3MS4yHS25uBoknu7B7X4SK9HWb1Vx3yekrBnKJ/y1IevZdgex6XEA6bNAxpGr86RHYgXkBwm2rNXrR2jGdYKvXc5Uqo5D4sLHVPn4MC6da5V6BBzhu84eOosMTZbK360pynn7OahOD7z4S+6rJ3w4tzHd+X8+FI4zY0d04+vQXJTyoyT8WbB7U2ekBIvFLrcYyeBrjX3z0t3fAGrvG8qMqVbEEztU4BCRyBxYPJwMB9J7GAp8nZbaUTlv6WDqkjNTeJb0edGoLdR9h4t3+9Gvx2c40rj1XB7ejlpYX8SWVOnlR5BNY8aaC6HSwRhKPIGjtszxsn4oDsc2o6e6xTSS/TtacJGYgHk/75a0IPW19bIT+B+8zIDloPnx/CRIdMQ15uLaqR0Y2hXB3KENBz+5xyGF/Gz2sAREEWYsrMpxjKRbPMEghsNMzJ9p5ZQS0bHHJkN3aAZnJseKe00p1nNBWyHoMLZZ4e9/yso5uQCAkHAKwrsbTsoZ0v0mbnAL5eFd7O2GK7HXG3tMUzECc36wN56NsaH2a3w6pzCpj+AYXd1CoyXPw5t7y9V9doumpiZsOFRjUw+/2/jOsc/T8i2RDIe1HaQVf8tIs7kWy"
`endif