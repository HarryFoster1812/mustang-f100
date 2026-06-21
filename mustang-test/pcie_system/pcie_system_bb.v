module pcie_system (
		input  wire        clk_clk,                                //                          clk.clk
		output wire [31:0] input_a_external_connection_export,     //  input_a_external_connection.export
		output wire [31:0] input_b_external_connection_export,     //  input_b_external_connection.export
		input  wire        pcie_a10_hip_0_refclk_clk,              //        pcie_a10_hip_0_refclk.clk
		input  wire        pcie_a10_hip_0_npor_npor,               //          pcie_a10_hip_0_npor.npor
		input  wire        pcie_a10_hip_0_npor_pin_perst,          //                             .pin_perst
		input  wire [31:0] pcie_a10_hip_0_hip_ctrl_test_in,        //      pcie_a10_hip_0_hip_ctrl.test_in
		input  wire        pcie_a10_hip_0_hip_ctrl_simu_mode_pipe, //                             .simu_mode_pipe
		input  wire        pcie_a10_hip_0_hip_serial_rx_in0,       //    pcie_a10_hip_0_hip_serial.rx_in0
		input  wire        pcie_a10_hip_0_hip_serial_rx_in1,       //                             .rx_in1
		input  wire        pcie_a10_hip_0_hip_serial_rx_in2,       //                             .rx_in2
		input  wire        pcie_a10_hip_0_hip_serial_rx_in3,       //                             .rx_in3
		input  wire        pcie_a10_hip_0_hip_serial_rx_in4,       //                             .rx_in4
		input  wire        pcie_a10_hip_0_hip_serial_rx_in5,       //                             .rx_in5
		input  wire        pcie_a10_hip_0_hip_serial_rx_in6,       //                             .rx_in6
		input  wire        pcie_a10_hip_0_hip_serial_rx_in7,       //                             .rx_in7
		output wire        pcie_a10_hip_0_hip_serial_tx_out0,      //                             .tx_out0
		output wire        pcie_a10_hip_0_hip_serial_tx_out1,      //                             .tx_out1
		output wire        pcie_a10_hip_0_hip_serial_tx_out2,      //                             .tx_out2
		output wire        pcie_a10_hip_0_hip_serial_tx_out3,      //                             .tx_out3
		output wire        pcie_a10_hip_0_hip_serial_tx_out4,      //                             .tx_out4
		output wire        pcie_a10_hip_0_hip_serial_tx_out5,      //                             .tx_out5
		output wire        pcie_a10_hip_0_hip_serial_tx_out6,      //                             .tx_out6
		output wire        pcie_a10_hip_0_hip_serial_tx_out7,      //                             .tx_out7
		input  wire        reset_reset,                            //                        reset.reset
		input  wire [31:0] result_y_external_connection_export     // result_y_external_connection.export
	);
endmodule

