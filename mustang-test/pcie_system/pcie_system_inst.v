	pcie_system u0 (
		.clk_clk                                (_connected_to_clk_clk_),                                //   input,   width = 1,                          clk.clk
		.input_a_external_connection_export     (_connected_to_input_a_external_connection_export_),     //  output,  width = 32,  input_a_external_connection.export
		.input_b_external_connection_export     (_connected_to_input_b_external_connection_export_),     //  output,  width = 32,  input_b_external_connection.export
		.pcie_a10_hip_0_refclk_clk              (_connected_to_pcie_a10_hip_0_refclk_clk_),              //   input,   width = 1,        pcie_a10_hip_0_refclk.clk
		.pcie_a10_hip_0_npor_npor               (_connected_to_pcie_a10_hip_0_npor_npor_),               //   input,   width = 1,          pcie_a10_hip_0_npor.npor
		.pcie_a10_hip_0_npor_pin_perst          (_connected_to_pcie_a10_hip_0_npor_pin_perst_),          //   input,   width = 1,                             .pin_perst
		.pcie_a10_hip_0_hip_ctrl_test_in        (_connected_to_pcie_a10_hip_0_hip_ctrl_test_in_),        //   input,  width = 32,      pcie_a10_hip_0_hip_ctrl.test_in
		.pcie_a10_hip_0_hip_ctrl_simu_mode_pipe (_connected_to_pcie_a10_hip_0_hip_ctrl_simu_mode_pipe_), //   input,   width = 1,                             .simu_mode_pipe
		.pcie_a10_hip_0_hip_serial_rx_in0       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in0_),       //   input,   width = 1,    pcie_a10_hip_0_hip_serial.rx_in0
		.pcie_a10_hip_0_hip_serial_rx_in1       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in1_),       //   input,   width = 1,                             .rx_in1
		.pcie_a10_hip_0_hip_serial_rx_in2       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in2_),       //   input,   width = 1,                             .rx_in2
		.pcie_a10_hip_0_hip_serial_rx_in3       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in3_),       //   input,   width = 1,                             .rx_in3
		.pcie_a10_hip_0_hip_serial_rx_in4       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in4_),       //   input,   width = 1,                             .rx_in4
		.pcie_a10_hip_0_hip_serial_rx_in5       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in5_),       //   input,   width = 1,                             .rx_in5
		.pcie_a10_hip_0_hip_serial_rx_in6       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in6_),       //   input,   width = 1,                             .rx_in6
		.pcie_a10_hip_0_hip_serial_rx_in7       (_connected_to_pcie_a10_hip_0_hip_serial_rx_in7_),       //   input,   width = 1,                             .rx_in7
		.pcie_a10_hip_0_hip_serial_tx_out0      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out0_),      //  output,   width = 1,                             .tx_out0
		.pcie_a10_hip_0_hip_serial_tx_out1      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out1_),      //  output,   width = 1,                             .tx_out1
		.pcie_a10_hip_0_hip_serial_tx_out2      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out2_),      //  output,   width = 1,                             .tx_out2
		.pcie_a10_hip_0_hip_serial_tx_out3      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out3_),      //  output,   width = 1,                             .tx_out3
		.pcie_a10_hip_0_hip_serial_tx_out4      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out4_),      //  output,   width = 1,                             .tx_out4
		.pcie_a10_hip_0_hip_serial_tx_out5      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out5_),      //  output,   width = 1,                             .tx_out5
		.pcie_a10_hip_0_hip_serial_tx_out6      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out6_),      //  output,   width = 1,                             .tx_out6
		.pcie_a10_hip_0_hip_serial_tx_out7      (_connected_to_pcie_a10_hip_0_hip_serial_tx_out7_),      //  output,   width = 1,                             .tx_out7
		.reset_reset                            (_connected_to_reset_reset_),                            //   input,   width = 1,                        reset.reset
		.result_y_external_connection_export    (_connected_to_result_y_external_connection_export_)     //   input,  width = 32, result_y_external_connection.export
	);

