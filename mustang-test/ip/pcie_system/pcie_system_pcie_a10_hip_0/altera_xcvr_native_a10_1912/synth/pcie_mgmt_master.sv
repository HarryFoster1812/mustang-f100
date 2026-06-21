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


`timescale 1ps/1ps

// Revision 2.0
module pcie_mgmt_master #(
    parameter CLOCKS_PER_SECOND = 125000000,  // Used for time calculations
    parameter PIO_OUT_SIZE      = 8,          // Width of PIO output port
    parameter PIO_IN_SIZE       = 8,          // Width of PIO input port
    parameter [PIO_OUT_SIZE-1:0] PIO_OUT_INIT_VALUE = 0,  // Initial value for pio_out registers
    parameter MEM_DEPTH         = 8,
    parameter ROM_DEPTH         = 512         // Depth of command ROM
//  parameter INIT_FILE_NAME    = ""          // If specified, ROM will be initialized from file using $readmemh
  ) (
  input                           clk,
  input                           reset,

  output  reg                     av_write,
  output  reg                     av_read,
  output  reg [30:0]              av_address,
  output  reg [31:0]              av_writedata,
  input       [31:0]              av_readdata,
  input                           av_waitrequest,

  output  reg [PIO_OUT_SIZE-1:0]  pio_out,
  input       [ PIO_IN_SIZE-1:0]  pio_in
);

import pcie_mgmt_functions_h::*;
import pcie_mgmt_commands_h::*;
import pcie_mgmt_program::*;


//localparam  LOAD_FROM_FILE = (INIT_FILE_NAME == "") ? 0 : 1;
//localparam  FILETYPE="hex";
localparam  ADDR_WIDTH = clogb2(ROM_DEPTH);

reg   [ROM_WIDTH-1:0]   rom [0:(ROM_DEPTH-1)];  // Command storage ROM
wire  [ADDR_WIDTH-1:0]  rom_address;
wire                    rom_read;
reg   [ ROM_WIDTH-1:0]  rom_data;

// PCIE Management Functions Variables
prom_struct_t           prom_set;

//*********************************************************************
//************************ Command ROM ********************************
// Output addressed ROM contents
always @ (posedge clk)
  if(rom_read)
    rom_data  <= rom[rom_address];

//********************** End Command ROM ******************************
//*********************************************************************


pcie_mgmt_cpu #(
    .PIO_OUT_SIZE       (PIO_OUT_SIZE),
    .PIO_IN_SIZE        (PIO_IN_SIZE ),
    .PIO_OUT_INIT_VALUE (PIO_OUT_INIT_VALUE),
    .ROM_DEPTH          (ROM_DEPTH   ),
    .MEM_DEPTH          (MEM_DEPTH)
    ) mgmt_cpu_inst (
  .clk            (clk            ),
  .reset          (reset          ),

  .av_write       (av_write       ),
  .av_read        (av_read        ),
  .av_address     (av_address     ),
  .av_writedata   (av_writedata   ),
  .av_readdata    (av_readdata    ),
  .av_waitrequest (av_waitrequest ),

  .rom_address    (rom_address    ),
  .rom_read       (rom_read       ),
  .rom_data       (rom_data       ),

  .pio_out        (pio_out        ), .pio_in         (pio_in         )
);


//generate if(LOAD_FROM_FILE == 0) begin : load_ram
  integer i;
  initial begin
    prom_set.clocks_per_second = CLOCKS_PER_SECOND;
    pre_process(prom_set);  // Pre process
    pcie_mgmt_program(prom_set);
    post_process(prom_set); // Post process program
    // Copy program from temporary prog_rom to rom
    for(i=0;i<ROM_DEPTH;i=i+1) begin
      rom[i] = prom_set.prog_rom[i];
    end
  end
//end
//
//else begin
//  if(FILETYPE == "hex") begin
//    initial begin
//      $readmemh(INIT_FILE_NAME, rom);
//    end
//  end else begin
//    initial begin
//      $readmemb(INIT_FILE_NAME, rom);
//    end
//  end
//end
//endgenerate

// Undefine previously defined macros
`ifdef MGMT_UNDEF
  `undef MGMT_PROGRAM_TASK
  `undef MGMT_UNDEF
`endif

endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "9f7FKMem3xoEo834YsY8nC6VEUnvJ5RZMOErQKGbdd755lekTjkRVkuwQmHNAbIoKgDtROehsGYjdD1Ws+QXWDmLQxWFWKDIyKWn83QezyV8o4OR0yndeZK/WJ2wFxwFn0ojQLRwrgC0CK48FufEz4FQfCsMaJEi8/7V8SZEoFgFwCJ0AmOl/4H+LNtjg2K8qhMVtMpIQdIJQUlSSG2rXu8RZdZeQswzTPpq6FkgCv98mfWNuRxdkPoNis2xEpMZW8amHArarE9npBEriH9SSeIixjsOWl3nM4AplxfpsvuTR2pHskBQvH8OAYdTSIGfGxBmzIThISg9jd/wGGYlU3gSQ2z9wqchZy7+Hnr8t1Qog65vynHh0Y7jgKX4F5snN/OO0lIKKt9jGnxRaOsoEu0MW+eOQOlwTS0IXbclGEAJ+3AowlRhRnGNkV/+Cq89Yrct70UJ8rezibpTOVjqyBoslDjwB2k+EbvL2JXBdirqWCuPBbWl1wgs/RqZ0DA6uibxH4h+q13rINZPceEutO9OlqjZWqt3eOSAc9ESKth9wU1hQezC9MguvXYYn9k8jefElhp+SuShc1CoWFqbbJppukLEnL8bYVoO6D+tMnkIobD0fFmCrha6IC/3lrZlE5MULegtOOAEzeloqQ8zCWCIw3SZHhE8jDsMPs23KsxfRCZkesH/Nf26mPH4cbyO4Bt5hNX0oKxVdgGbDyv5hvhHwS2TyNwXJDm3333i8p6IeqQhw4DehnGPBde9JoQ619QyI4QsX7w5DMPlw8cWsVf6jxZdNF4zLAqHER52nElG3sSZ+VpVHKmxDvKQM7UFCqiKv8eM1P3yCLwLVlTw36UqDftVY2h3Xo501odGYfl5hxXzS45lQ7Mmh9wGGSRk4YmvfK6SIdya72eBMA81LZfTlqN1u3Mp0j/ZcJW4iRD0FkNqqoFP8DCXSqrTWEj4ZTAhrxs2qyVLac1COYcQyDKf69g6bqNtXNI0Wn9NeUuE5X6u4nBUZkZuZpx6l/m7"
`endif