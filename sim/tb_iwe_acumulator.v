`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2025 13:53:47
// Design Name: 
// Module Name: tb_iwe_acumulator
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_iwe_accumulator;

    // --- Parametry ---
    // Parametry ROI (zgodne z Twoim tb_load_events.v)
    localparam [10:0] ROI_X = 115;
    localparam [9:0]  ROI_Y = 29;
    localparam [10:0] ROI_W = 40;
    localparam [9:0]  ROI_H = 40;

    // --- Sygna³y (Rejestry) do sterowania modu³em UUT ---
    reg clk;
    reg rst;
    reg valid_in;
    
    // Wagi
    reg [32:0] w0, w1, w2, w3;
    // Pochodne (w tym teœcie nieu¿ywane, ale musz¹ byæ pod³¹czone)
    reg [32:0] dx0, dx1, dx2, dx3;
    reg [32:0] dy0, dy1, dy2, dy3;
    
    // Parametry ROI
    reg [10:0] roi_x_reg;
    reg [9:0]  roi_y_reg;
    reg [10:0] roi_w_reg;
    reg [9:0]  roi_h_reg;

    // Wspó³rzêdne
    reg [10:0] x_warped_int_reg;
    reg [9:0]  y_warped_int_reg;
    
    // --- Sygna³y (Wire) do odczytu z modu³u UUT ---
    wire done_accumulation; // Na razie nieu¿ywane

    // =========================================================================
    // Instancja modu³u pod testem (UUT - Unit Under Test)
    // =========================================================================
    iwe_accumulator uut (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        
        .w0(w0), .w1(w1), .w2(w2), .w3(w3),
        .dx0(dx0), .dx1(dx1), .dx2(dx2), .dx3(dx3),
        .dy0(dy0), .dy1(dy1), .dy2(dy2), .dy3(dy3),
        
        .roi_x(roi_x_reg),
        .roi_y(roi_y_reg),
        .roi_w(roi_w_reg),
        .roi_h(roi_h_reg),
        
        .x_warped_int(x_warped_int_reg),
        .y_warped_int(y_warped_int_reg),
        
        .done_accumulation(done_accumulation)
    );

    // =========================================================================
    // Generator Zegara
    // =========================================================================
    always #5 clk = ~clk; // Zegar 100MHz (cykl 10ns)

    // =========================================================================
    // Procedura testowa
    // =========================================================================
    initial begin
        $display("=== Rozpoczêcie symulacji iwe_accumulator (Test Adresowania) ===");
        
        // 1. Inicjalizacja i Reset
        clk = 0;
        rst = 1;
        valid_in = 0;
        w0 = 0; w1 = 0; w2 = 0; w3 = 0;
        dx0 = 0; dx1 = 0; dx2 = 0; dx3 = 0;
        dy0 = 0; dy1 = 0; dy2 = 0; dy3 = 0;
        x_warped_int_reg = 0;
        y_warped_int_reg = 0;

        // Ustawienie statycznych parametrów ROI
        roi_x_reg = ROI_X;
        roi_y_reg = ROI_Y;
        roi_w_reg = ROI_W;
        roi_h_reg = ROI_H;

        // Zwolnienie resetu
        #20; // Czekaj 20ns
        rst = 0;
        
        // Czekaj na zbocze zegara
        @(posedge clk);
        
        // --- CYKL 1 ---
        // Wejœcie: (x=115, y=29) -> (rel_x=0, rel_y=0) -> Case 2'b00
        $display("Cykl 1: (x=115, y=29), (rel=0,0) -> Case 00");
        valid_in = 1'b1;
        x_warped_int_reg = 115;
        y_warped_int_reg = 29;
        w0 = 1; w1 = 2; w2 = 3; w3 = 4;
        @(posedge clk);

        // --- CYKL 2 ---
        // Wejœcie: (x=115, y=30) -> (rel_x=0, rel_y=1) -> Case 2'b01
        $display("Cykl 2: (x=115, y=30), (rel=0,1) -> Case 01");
        x_warped_int_reg = 115;
        y_warped_int_reg = 30;
        w0 = 5; w1 = 6; w2 = 7; w3 = 8;
        @(posedge clk);
        
        // --- CYKL 3 ---
        // Wejœcie: (x=116, y=29) -> (rel_x=1, rel_y=0) -> Case 2'b10
        $display("Cykl 3: (x=116, y=29), (rel=1,0) -> Case 10");
        x_warped_int_reg = 116;
        y_warped_int_reg = 29;
        w0 = 9; w1 = 10; w2 = 11; w3 = 12;
        @(posedge clk);

        // --- CYKL 4 ---
        // Wejœcie: (x=116, y=30) -> (rel_x=1, rel_y=1) -> Case 2'b11
        $display("Cykl 4: (x=116, y=30), (rel=1,1) -> Case 11");
        x_warped_int_reg = 116;
        y_warped_int_reg = 30;
        w0 = 13; w1 = 14; w2 = 15; w3 = 16;
        @(posedge clk);

        // 5. Zakoñczenie
        valid_in = 1'b0;
        w0 = 0; w1 = 0; w2 = 0; w3 = 0;
        
        // Poczekaj chwilê, aby potoki zapisu siê opró¿ni³y
        #50;
        
        $display("=== Test zakoñczony. SprawdŸ zawartoœæ BRAM w symulatorze. ===");
        $finish;
    end

endmodule
