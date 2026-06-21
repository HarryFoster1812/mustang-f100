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


// Clocked priority encoder with state
//
// On each clock cycle, updates state to show which request is granted.
// Most recent grant holder is always the highest priority.
// If current grant holder is not making a request, while others are, 
// then new grant holder is always the requester with lowest bit number.
// If no requests, current grant holder retains grant state

// $Header$

`timescale 1 ns / 1 ns
//altera message_off 16753
module alt_xcvr_arbiter #(
	parameter width = 2
) (
	input  wire clock,
	input  wire [width-1:0] req,	// req[n] requests for this cycle
	output reg  [width-1:0] grant	// grant[n] means requester n is grantee in this cycle
);

	wire idle;	// idle when no requests
	wire [width-1:0] keep;	// keep[n] means requester n is requesting, and already has the grant
							// Note: current grantee is always highest priority for next grant
	wire [width-1:0] take;	// take[n] means requester n is requesting, and there are no higher-priority requests

	assign keep = req & grant;	// current grantee is always highest priority for next grant
	assign idle = ~| req;		// idle when no requests

	initial begin
		grant = 0;
	end

	// grant next state depends on current grant and take priority
	always @(posedge clock) begin
		grant <= 
// synthesis translate_off
                    (grant === {width{1'bx}})? {width{1'b0}} :
// synthesis translate_on
				keep				// if current grantee is requesting, gets to keep grant
				 | ({width{idle}} & grant)	// if no requests, grant state remains unchanged
				 | take;			// take applies only if current grantee is not requesting
	end

	// 'take' bus encodes priority.  Request with lowest bit number wins when current grantee not requesting
	assign take[0] = req[0]
					 & (~| (keep & ({width{1'b1}} << 1)));	// no 'keep' from lower-priority inputs
	genvar i;
	generate
	for (i=1; i < width; i = i + 1) begin : arb
		assign take[i] = req[i]
						 & (~| (keep & ({width{1'b1}} << (i+1))))	// no 'keep' from lower-priority inputs
						 & (~| (req & {i{1'b1}}));	// no 'req' from higher-priority inputs
	end
	endgenerate
endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "OoAK/OeD95saBag21wKbeOniK5lEsQV6CatpWImROaWrlt7d15+KOarjcKQpv+HI8kcWytjaBC1VUJCBhd7987LSQ3urljI+5YO8iHfomaCmQJ4kK56GwRk+aDY40PsambvEKgYkWcrFzN/EaTzhT9IzofBnfockd1MjdPbY2AU/ZXatGbP0AWc4hj6P/DceEGF1i/VH3mGhZf/HWeBKXZKA+m8w3VqgDmjlnateFAbXTvY5ZV4EGT5/EMKlKp3oZca6Z6xBB0aGJo5HIP9gxclxT1cfY53JkKkXMEiE+ePWbSchQWd5HoEC5nvqF7xqG+hmmuPDXIQHwyELvMJeJf6gWCYdgFpogH9/zfWuifJJRFOa6Xv+2bnehOxZvP1fF5HKTFzF1+GXyJJq5SUs3cZTTJIoLDI96BSL+QcqxZx/crItxpzFRgweuNIi8e+0tmFSZy2/rk9V09Sk4z7Y+9oJZ9bK/3x+2q4Xr8Px56MEqi+OLWD4K6hETIY6MWE7HrOOhpSLwvfxPfVOFWMJBPUf2T2BqCDDJ9K4JvW0YRgWPiHoke3ejXUEtaClTiH5A9P8ncAeZylWh0bSrjporsx+O3xv6A46pnOAaU74qbITfM/KD0Advhe/ptRDCutwoGIJCUWPeP7NrYZ7cerR/CFaatGuO/hwsivQyowBo+heonNxE6SOXfU9nFLJsAg3LjoZJ8NMz7IRfcWYrjNYkc64Gkfp+7Yz2jKPKOKJU6uNhtTTOhSmT0SnQZ1YgPlfJpD4HHrP0kn/qVhWxX1uloCP26GidMwGavYebIVzipYf0n6VfkdIVDMWb9NXiF86/J5Pdiiv+hTEDmnUMVhBm0kWr0NFKPW63cKxFQ00+lRVJH2cMcxqNm6z1jIcFj9N9/tUGgEM5fI97PmlPunWYteU/6BHVgBNla28ksckQHQOdErv27MtDu54OsmBrAyyeex7xFxwpM3KnJEKz9o88ouaBtXKK2d14FPfgVLJ9jOSdTeR5gRiKwkz5JMKEESg"
`endif