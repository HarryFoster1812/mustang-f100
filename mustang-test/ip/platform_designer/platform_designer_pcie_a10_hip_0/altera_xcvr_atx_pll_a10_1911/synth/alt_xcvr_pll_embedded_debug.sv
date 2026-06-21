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


module alt_xcvr_pll_embedded_debug #(
  parameter dbg_capability_reg_enable   = 0,
  parameter dbg_user_identifier         = 0,
  parameter dbg_stat_soft_logic_enable  = 0,
  parameter dbg_ctrl_soft_logic_enable  = 0,
  parameter en_master_cgb               = 0
) (
  // avmm signals
  input         avmm_clk,
  input         avmm_reset,
  input  [8:0]  avmm_address,
  input  [7:0]  avmm_writedata,
  input         avmm_write,
  input         avmm_read,
  output [7:0]  avmm_readdata,
  output        avmm_waitrequest,

  // input signals from the core
  input         in_pll_powerdown,
  input         in_pll_locked,
  input         in_pll_cal_busy,
  input         in_avmm_busy,

  // output signals to the ip
  output        out_pll_powerdown
);

wire        prbs_done_sync;
wire        csr_prbs_snapshot;
wire        csr_prbs_count_en;
wire        csr_prbs_reset;
wire [47:0] prbs_err_count;
wire [47:0] prbs_bit_count;

alt_xcvr_pll_avmm_csr #(
  .dbg_capability_reg_enable   ( dbg_capability_reg_enable ),
  .dbg_user_identifier         ( dbg_user_identifier ),
  .dbg_stat_soft_logic_enable  ( dbg_stat_soft_logic_enable ),
  .dbg_ctrl_soft_logic_enable  ( dbg_ctrl_soft_logic_enable ),
  .en_master_cgb               ( en_master_cgb)
) embedded_debug_soft_csr (
  // avmm signals
  .avmm_clk                            (avmm_clk),
  .avmm_reset                          (avmm_reset),
  .avmm_address                        (avmm_address),
  .avmm_writedata                      (avmm_writedata),
  .avmm_write                          (avmm_write),
  .avmm_read                           (avmm_read),
  .avmm_readdata                       (avmm_readdata),
  .avmm_waitrequest                    (avmm_waitrequest),

  // input status signals from the channel
  .pll_powerdown                       (in_pll_powerdown),
  .pll_locked                          (in_pll_locked),
  .pll_cal_busy                        (in_pll_cal_busy),
  .avmm_busy                           (in_avmm_busy),

  // output control signals
  .csr_pll_powerdown                   (out_pll_powerdown)
);

endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "lWhEWCeoilMOemvhJKz19bcMOj3RBg9NDO7eW1fVQl4zDwHojGk8KpLHPNCD2T46F8vVSKQHOKIVo74xpAMgdv0TOBiYVXqGq4SG13XPNqEkFrARB1XN3GzFV8+G8v6qVs7A46i0IRYCx8OGqc0E0z7J7tm4smne7HNK1dr7G89s6cFvSPy676UWoDwS1IwUNvqsEZZw75lz+sz02PEhQRzRX4Sv7WZ6Lmj8yVG1K3FlJHEsuh6s1NZjk2fVNSe7leUegdJAvNBHir+i6mOVKj4mMZQgz73d8lJsItqtnxk1pUIc0wt3U7iOjBGBvelMksK+DjYuCk2MBORzpirDN2sPLnNDnyKt+VsAiF5czOBN7+HhZn8jPOnbi79OMImc/VJPq7K0Rtn3vtMXoK1/flDbWIb32eV11JvUScGNHgXtMYWMYnbMuU66rpImT/5+1Px/Dcz0i8g3dIwOQlASWpXaRI/8n53UMO0VbAaftFCkMLmx/qnUa5clOSsXfkXAUL1Y3QhRrz41QP7rG9H+YWD+Yow7qbzs/Unk++9K5MrL6L/iJQuqmU2QADwCiSRWM6iu1o2ydxPu9RZwTYSzwRADs5kqUMIKKG8QAwyJVXjRgcxhomuAmJsjacAXOI1x0bCNk7OaX40/iGF1K50BkDnzPwjpPn0q4XCprWu/dwx8Vn7aVTFVoFSfAj3wkGchQjmRvtuvzh704s1lvgEJpkutxLXUS6Y4y/wTQfYCOKvzc9T9gby0zZK49xVxY972g9ikISpu0BN1oKVz+AxZZq5BYQuNWHaXRLXPpgAzV+zyLYA0+4u2TfaU/M6nVXRzmAn6QJMf1qzjuf4FdE4WLeoM/5ySGL7gd9AVHMWduiuyfen5vmYmIC2Aq0YuhwYlAgaeAM5V+LZfkYk9euvFxmI4VZI0qwIpoVkL353ekEErC0Ad5MmxX3UC4CZU0r4X8Yb8mEKSvjGxK8R/m47dRd60xuqWwnVsiBXjCiD4HIULWJLAuo9/P+r2NDsD/s98"
`endif