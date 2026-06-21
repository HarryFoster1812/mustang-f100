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


`timescale 1 ps/1 ps

module alt_xcvr_native_rcfg_arb #(
  parameter total_masters   = 4,
  parameter channels        = 1,
  parameter address_width   = 10,
  parameter data_width      = 32
) (
  // Basic AVMM inputs
  input  [channels-1:0]              reconfig_clk,
  input  [channels-1:0]              reconfig_reset,

  // User AVMM input
  input  [channels-1:0]               user_read,
  input  [channels-1:0]               user_write,
  input  [channels*address_width-1:0] user_address,
  input  [channels*data_width-1:0]    user_writedata,
  input  [channels-1:0]               user_read_write,
  output [channels-1:0]               user_waitrequest,

  // Reconfig Steamer AVMM input
  input  [channels-1:0]               strm_read,
  input  [channels-1:0]               strm_write,
  input  [channels*address_width-1:0] strm_address,
  input  [channels*data_width-1:0]    strm_writedata,
  input  [channels-1:0]               strm_read_write,
  output [channels-1:0]               strm_waitrequest,

  // ODI AVMM input
  input  [channels-1:0]               odi_read,
  input  [channels-1:0]               odi_write,
  input  [channels*address_width-1:0] odi_address,
  input  [channels*data_width-1:0]    odi_writedata,
  input  [channels-1:0]               odi_read_write,
  output [channels-1:0]               odi_waitrequest,
  
  // ADME AVMM input
  input  [channels-1:0]               jtag_read,
  input  [channels-1:0]               jtag_write,
  input  [channels*address_width-1:0] jtag_address,
  input  [channels*data_width-1:0]    jtag_writedata,
  input  [channels-1:0]               jtag_read_write,
  output [channels-1:0]               jtag_waitrequest,

  // PCIe DFE IP
  input  [channels-1:0]               pcie_dfe_read,
  input  [channels-1:0]               pcie_dfe_write,
  input  [channels*address_width-1:0] pcie_dfe_address,
  input  [channels*data_width-1:0]    pcie_dfe_writedata,
  input  [channels-1:0]               pcie_dfe_read_write,
  output [channels-1:0]               pcie_dfe_waitrequest,

  // AVMM output the channel and the CSR
  input  [channels-1:0]               avmm_waitrequest,
  output [channels-1:0]               avmm_read,
  output [channels-1:0]               avmm_write,
  output [channels*address_width-1:0] avmm_address,
  output [channels*data_width-1:0]    avmm_writedata
);

// General wires
wire [channels*total_masters-1:0] grant;
wire [channels-1:0]               strm_grants;
wire [channels-1:0]               user_read_write_lcl;

// Variables for the generate loops 
genvar ig; // For bus widths
genvar jg; // For Channels
generate for(jg=0;jg<channels;jg=jg+1) begin: g_arb

    /*********************************************************************/
    // case: 309705
    // Simulation fix.  When the user inputs drive x at the beginning of simulation,
    // then even after a reset, the grant will have been assigned a value of x.
    // since there is a loopback in the RTL, the value will continue to be x,
    // and gets reflected on avmm_readdata and avmm_waitrequest.  once an avmm master
    // requests a read or write, the x value for grant will correct itself.
    /**********************************************************************/
    assign user_read_write_lcl[jg] = 
                                     // synthesis translate_off
                                       (user_read_write[jg] === 1'bx) ? 1'b0 : 
                                     // synthesis translate_on
                                       user_read_write[jg];
    


    /**********************************************************************/
    // Per Instance instantiations and assignments
    // Priority in decreasing order is embedded reconfig -> odi -> user AVMM -> JTAG
    /**********************************************************************/
    alt_xcvr_arbiter #(
          .width (total_masters)
    ) arbiter_inst (
          .clock (reconfig_clk[jg]),
          .req   ({jtag_read_write[jg], user_read_write_lcl[jg], odi_read_write[jg], strm_read_write[jg], pcie_dfe_read_write[jg]}),
          .grant (grant[jg*total_masters+:total_masters])
    );
   
    // Assign the grant signal
    assign strm_grants[jg] = grant[(jg*total_masters)+1];
    
    // Use the grant as a mask for the varoius read and writs signals
    // if you or them all together, it will generate the read/write request if any are high
    // For streamer write/read condition - if broadcasting, wait for all channels to receive grant before asserting write/read
    assign avmm_write[jg] =  |(grant[jg*total_masters+:total_masters] & {jtag_write[jg], user_write[jg], odi_write[jg], ((~&strm_write | &strm_grants) & strm_write[jg]), pcie_dfe_write[jg]});
    assign avmm_read[jg]  =  |(grant[jg*total_masters+:total_masters] & {jtag_read[jg],  user_read[jg],  odi_read[jg],  ((~&strm_read  | &strm_grants) & strm_read[jg]), pcie_dfe_read[jg]});
    
    // Split the wait request, and if the grant is asserted to any one master, assert wait request to all others
    assign {jtag_waitrequest[jg], user_waitrequest[jg], odi_waitrequest[jg], strm_waitrequest[jg], pcie_dfe_waitrequest[jg]} = (~grant[jg*total_masters+:total_masters] | {total_masters{avmm_waitrequest[jg]}});
    
    // Since thse are busses, the logic must be done in a bit-wise fashion; hence the for loop
    // Generate the address for the bus width 
    for(ig=0; ig<address_width;ig=ig+1) begin: g_avmm_address
      assign avmm_address[jg*address_width + ig] = |(grant[jg*total_masters+:total_masters] & {jtag_address[jg*address_width + ig], user_address[jg*address_width + ig], odi_address[jg*address_width + ig], strm_address[jg*address_width + ig], pcie_dfe_address[jg*address_width + ig]});
    end // End g_avmm_address
    
    // Generate the write data for the bus width
    for(ig=0; ig<data_width;ig=ig+1) begin: g_avmm_writdata
      assign avmm_writedata[jg*data_width+ ig] = |(grant[jg*total_masters+:total_masters] & {jtag_writedata[jg*data_width + ig], user_writedata[jg*data_width + ig],odi_writedata[jg*data_width + ig], strm_writedata[jg*data_width + ig], pcie_dfe_writedata[jg*data_width + ig]});
    end // End g_avmm_writedata
  
  end //End for channel-wise for loop
endgenerate // End generate 
endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "9f7FKMem3xoEo834YsY8nC6VEUnvJ5RZMOErQKGbdd755lekTjkRVkuwQmHNAbIoKgDtROehsGYjdD1Ws+QXWDmLQxWFWKDIyKWn83QezyV8o4OR0yndeZK/WJ2wFxwFn0ojQLRwrgC0CK48FufEz4FQfCsMaJEi8/7V8SZEoFgFwCJ0AmOl/4H+LNtjg2K8qhMVtMpIQdIJQUlSSG2rXu8RZdZeQswzTPpq6FkgCv/7+Fcb5cRU0kBAn7Z0uMK0nBIisJ7pr7YzWJto8+iB0gmHToUTgGmF1CR8aDQeQzrq9o2qNNJceXV+3tPMlvmBX+pOIndZZtcsslAF/Rwfud5LFn55E+Cn7PrHhgo+XIcHKZLhbGVnLhKZhGyhIfc9CUp8UjjCGH8usfhnqnK/ABjw42ttfH9tYAl2ONue3g6U07B5AARbJTREu4oB538Z31jFv/+cEALjuaoMK1lu8NWjjtYGzWtUioIKprJ9oCYyLhwFfryS7PS6fYkyKEW1FD0K31ERBtlynvz5GGStPUx7wbDucCpZIGJpHdGX4RESoaAFiNE0v6b0HGhvhXkCni9sUQkhughd6/puLoWvHwzjjxreynr8x7oFIJRkRbizfKh2OkWi22iv0m90HoEoVQjSo3QbO7ET6uyTFqigiapW1EiQw5iN+EAx+AX4gpRwNrjOGEhS0KjY/17wNZsqrHl0MwLnTYh8yNNHqITZxUvCXZ+bljA1fLXtZ4CrtJ2NUZfZqgpK1QXvVVBVDe0jWK1ndi7o2844LTpVoCTRcIUmrgmA7h3I8h20NsS49owMcnBypvxzNbLUo3CRiEoLWSPa5GJOOXteKJsL2wclR6Arrka2zZle0gpnnoox88HqA66b/C9Hf3Fyvsv3eP8vD3AnyZ/gGphmyK4kEA0AOqd3NbW4qAV1qk8+VaOea+/LdEl93Fsoo2/iHOu9MAt37OZSCub5mlysVXnKjf2xttEpcFaEayKf5nPAUh8wXqOSsxpynFcR4NpYkyWned2x"
`endif