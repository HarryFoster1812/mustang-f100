	component pcie_system is
		port (
			clk_clk                                : in  std_logic                     := 'X';             -- clk
			input_a_external_connection_export     : out std_logic_vector(31 downto 0);                    -- export
			input_b_external_connection_export     : out std_logic_vector(31 downto 0);                    -- export
			pcie_a10_hip_0_refclk_clk              : in  std_logic                     := 'X';             -- clk
			pcie_a10_hip_0_npor_npor               : in  std_logic                     := 'X';             -- npor
			pcie_a10_hip_0_npor_pin_perst          : in  std_logic                     := 'X';             -- pin_perst
			pcie_a10_hip_0_hip_ctrl_test_in        : in  std_logic_vector(31 downto 0) := (others => 'X'); -- test_in
			pcie_a10_hip_0_hip_ctrl_simu_mode_pipe : in  std_logic                     := 'X';             -- simu_mode_pipe
			pcie_a10_hip_0_hip_serial_rx_in0       : in  std_logic                     := 'X';             -- rx_in0
			pcie_a10_hip_0_hip_serial_rx_in1       : in  std_logic                     := 'X';             -- rx_in1
			pcie_a10_hip_0_hip_serial_rx_in2       : in  std_logic                     := 'X';             -- rx_in2
			pcie_a10_hip_0_hip_serial_rx_in3       : in  std_logic                     := 'X';             -- rx_in3
			pcie_a10_hip_0_hip_serial_rx_in4       : in  std_logic                     := 'X';             -- rx_in4
			pcie_a10_hip_0_hip_serial_rx_in5       : in  std_logic                     := 'X';             -- rx_in5
			pcie_a10_hip_0_hip_serial_rx_in6       : in  std_logic                     := 'X';             -- rx_in6
			pcie_a10_hip_0_hip_serial_rx_in7       : in  std_logic                     := 'X';             -- rx_in7
			pcie_a10_hip_0_hip_serial_tx_out0      : out std_logic;                                        -- tx_out0
			pcie_a10_hip_0_hip_serial_tx_out1      : out std_logic;                                        -- tx_out1
			pcie_a10_hip_0_hip_serial_tx_out2      : out std_logic;                                        -- tx_out2
			pcie_a10_hip_0_hip_serial_tx_out3      : out std_logic;                                        -- tx_out3
			pcie_a10_hip_0_hip_serial_tx_out4      : out std_logic;                                        -- tx_out4
			pcie_a10_hip_0_hip_serial_tx_out5      : out std_logic;                                        -- tx_out5
			pcie_a10_hip_0_hip_serial_tx_out6      : out std_logic;                                        -- tx_out6
			pcie_a10_hip_0_hip_serial_tx_out7      : out std_logic;                                        -- tx_out7
			reset_reset                            : in  std_logic                     := 'X';             -- reset
			result_y_external_connection_export    : in  std_logic_vector(31 downto 0) := (others => 'X')  -- export
		);
	end component pcie_system;

	u0 : component pcie_system
		port map (
			clk_clk                                => CONNECTED_TO_clk_clk,                                --                          clk.clk
			input_a_external_connection_export     => CONNECTED_TO_input_a_external_connection_export,     --  input_a_external_connection.export
			input_b_external_connection_export     => CONNECTED_TO_input_b_external_connection_export,     --  input_b_external_connection.export
			pcie_a10_hip_0_refclk_clk              => CONNECTED_TO_pcie_a10_hip_0_refclk_clk,              --        pcie_a10_hip_0_refclk.clk
			pcie_a10_hip_0_npor_npor               => CONNECTED_TO_pcie_a10_hip_0_npor_npor,               --          pcie_a10_hip_0_npor.npor
			pcie_a10_hip_0_npor_pin_perst          => CONNECTED_TO_pcie_a10_hip_0_npor_pin_perst,          --                             .pin_perst
			pcie_a10_hip_0_hip_ctrl_test_in        => CONNECTED_TO_pcie_a10_hip_0_hip_ctrl_test_in,        --      pcie_a10_hip_0_hip_ctrl.test_in
			pcie_a10_hip_0_hip_ctrl_simu_mode_pipe => CONNECTED_TO_pcie_a10_hip_0_hip_ctrl_simu_mode_pipe, --                             .simu_mode_pipe
			pcie_a10_hip_0_hip_serial_rx_in0       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in0,       --    pcie_a10_hip_0_hip_serial.rx_in0
			pcie_a10_hip_0_hip_serial_rx_in1       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in1,       --                             .rx_in1
			pcie_a10_hip_0_hip_serial_rx_in2       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in2,       --                             .rx_in2
			pcie_a10_hip_0_hip_serial_rx_in3       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in3,       --                             .rx_in3
			pcie_a10_hip_0_hip_serial_rx_in4       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in4,       --                             .rx_in4
			pcie_a10_hip_0_hip_serial_rx_in5       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in5,       --                             .rx_in5
			pcie_a10_hip_0_hip_serial_rx_in6       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in6,       --                             .rx_in6
			pcie_a10_hip_0_hip_serial_rx_in7       => CONNECTED_TO_pcie_a10_hip_0_hip_serial_rx_in7,       --                             .rx_in7
			pcie_a10_hip_0_hip_serial_tx_out0      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out0,      --                             .tx_out0
			pcie_a10_hip_0_hip_serial_tx_out1      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out1,      --                             .tx_out1
			pcie_a10_hip_0_hip_serial_tx_out2      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out2,      --                             .tx_out2
			pcie_a10_hip_0_hip_serial_tx_out3      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out3,      --                             .tx_out3
			pcie_a10_hip_0_hip_serial_tx_out4      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out4,      --                             .tx_out4
			pcie_a10_hip_0_hip_serial_tx_out5      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out5,      --                             .tx_out5
			pcie_a10_hip_0_hip_serial_tx_out6      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out6,      --                             .tx_out6
			pcie_a10_hip_0_hip_serial_tx_out7      => CONNECTED_TO_pcie_a10_hip_0_hip_serial_tx_out7,      --                             .tx_out7
			reset_reset                            => CONNECTED_TO_reset_reset,                            --                        reset.reset
			result_y_external_connection_export    => CONNECTED_TO_result_y_external_connection_export     -- result_y_external_connection.export
		);

