`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.11.2025 11:51:25
// Design Name: 
// Module Name: tb_weigths_accum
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


module tb_weigths_accum(

    );
 parameter BATCH_SIZE = 5000;

    // ROI parametry (z Pythona)
    localparam [10:0] ROI_X = 100;
    localparam [9:0]  ROI_Y = 100;
    localparam [10:0] ROI_W = 5;
    localparam [9:0]  ROI_H = 5;

    // Bufory tymczasowe (do $fscanf)
    integer t_int, x_int, y_int, p_int;
    integer file, r, i;
    integer j;
    
    
    // Tablice bitowe (do odczytu)
    reg [31:0] t_array [0:BATCH_SIZE-1];
    reg [10:0] x_array [0:BATCH_SIZE-1];
    reg [9:0]  y_array [0:BATCH_SIZE-1];
    reg        p_array [0:BATCH_SIZE-1];

    // Sygna³y do modu³u filtruj¹cego
    reg clk, rst;
    reg valid_in;
    reg [31:0] t_in;
    reg [10:0] x_in;
    reg [9:0]  y_in;
    reg        p_in;

    // Generacja zegara
    always #1 clk = ~clk;

    // Instancja modu³u filtruj¹cego
    process_events #(
        .BATCH_SIZE(BATCH_SIZE)
    ) uut (
        .clk(clk),
        .rst(rst),
        .valid_in(valid_in),
        .t_in(t_in),
        .x_in(x_in),
        .y_in(y_in),
        .p_in(p_in),
        .roi_x(ROI_X),
        .roi_y(ROI_Y),
        .roi_w(ROI_W),
        .roi_h(ROI_H)
    );

    initial begin
        clk = 0;
        rst = 1;
        valid_in = 0;
        #20;
        rst = 0;

        $display("=== Start symulacji wczytywania eventów ===");

        file = $fopen("ROI_test.txt", "r");
        if (file == 0) begin
            $display("B³¹d: nie mo¿na otworzyæ pliku ROI_test.txt");
            $finish;
        end

        i = 0;
        while (!$feof(file) && i < BATCH_SIZE) begin
            r = $fscanf(file, "%d %d %d %d\n", t_int, x_int, y_int, p_int);
            if (r == 4) begin
                t_array[i] = t_int[31:0];
                x_array[i] = x_int[10:0];
                y_array[i] = y_int[9:0];
                p_array[i] = p_int[0];
                i = i + 1;
            end
        end
        $fclose(file);
        $display("Za³adowano %0d eventów z pliku.", i);

        // Symulacyjne podanie danych do modu³u filtruj¹cego
        for (j = 0; j < i; j = j + 1) begin
            @(posedge clk);
            valid_in = 1;
            t_in = t_array[j];
            x_in = x_array[j];
            y_in = y_array[j];
            p_in = p_array[j];
        end

        @(posedge clk);
        valid_in = 0;
    end
    
endmodule
