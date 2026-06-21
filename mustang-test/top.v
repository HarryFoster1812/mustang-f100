module top (
    input  wire        clk_100mhz,    // Reference clock input
    input  wire        perst_n,       // PCIe Fundamental Reset pin from slot
    input  wire [7:0]  pcie_rx,       // Physical PCIe RX Serial Lanes
    output wire [7:0]  pcie_tx        // Physical PCIe TX Serial Lanes
);

    wire [31:0] reg_a;
    wire [31:0] reg_b;
    wire [31:0] reg_y;

    assign reg_y = reg_a + reg_b;

    pcie_system u0 (
        .clk_clk                                (clk_100mhz),
        
        // Data outputs from the host writes
        .input_a_external_connection_export     (reg_a),     
        .input_b_external_connection_export     (reg_b),     
        
        .pcie_a10_hip_0_refclk_clk              (clk_100mhz),              
        .pcie_a10_hip_0_npor_npor               (perst_n),               
        .pcie_a10_hip_0_npor_pin_perst          (perst_n),          
        
        .pcie_a10_hip_0_hip_ctrl_test_in        (32'b0),        
        .pcie_a10_hip_0_hip_ctrl_simu_mode_pipe (1'b0), 
        
        // Transceiver routing
        .pcie_a10_hip_0_hip_serial_rx_in0       (pcie_rx[0]),       
        .pcie_a10_hip_0_hip_serial_rx_in1       (pcie_rx[1]),       
        .pcie_a10_hip_0_hip_serial_rx_in2       (pcie_rx[2]),       
        .pcie_a10_hip_0_hip_serial_rx_in3       (pcie_rx[3]),       
        .pcie_a10_hip_0_hip_serial_rx_in4       (pcie_rx[4]),       
        .pcie_a10_hip_0_hip_serial_rx_in5       (pcie_rx[5]),       
        .pcie_a10_hip_0_hip_serial_rx_in6       (pcie_rx[6]),       
        .pcie_a10_hip_0_hip_serial_rx_in7       (pcie_rx[7]),       
        .pcie_a10_hip_0_hip_serial_tx_out0      (pcie_tx[0]),      
        .pcie_a10_hip_0_hip_serial_tx_out1      (pcie_tx[1]),      
        .pcie_a10_hip_0_hip_serial_tx_out2      (pcie_tx[2]),      
        .pcie_a10_hip_0_hip_serial_tx_out3      (pcie_tx[3]),      
        .pcie_a10_hip_0_hip_serial_tx_out4		(pcie_tx[4]),      
        .pcie_a10_hip_0_hip_serial_tx_out5      (pcie_tx[5]),      
        .pcie_a10_hip_0_hip_serial_tx_out6      (pcie_tx[6]),      
        .pcie_a10_hip_0_hip_serial_tx_out7      (pcie_tx[7]),      
        
        .reset_reset                            (~perst_n),                            
        
        .result_y_external_connection_export    (reg_y)     
    );

endmodule
