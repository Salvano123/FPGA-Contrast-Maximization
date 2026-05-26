`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.11.2025 18:24:37
// Design Name: 
// Module Name: main_module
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
module main_module(
    output wire fan_en 
    );
    assign fan_en = 1'b1;
    // =========================================================================
    // 1. ZEGAR I RESET (Zynq PS)
    // =========================================================================
    wire pl_clk;
    wire pl_resetn;
    
    zynq_ultra_ps_e_0 zynq_inst (
        .pl_clk0(pl_clk),
        .pl_resetn0(pl_resetn)
    );

    wire sys_rst = !pl_resetn;


    // =========================================================================
    // 2. STEROWANIE BATCHAMI (FSM Feeder)
    // =========================================================================
    
    localparam BATCH_SIZE = 5000;
    
    // Definicja stanów
    localparam S_STARTUP      = 0; // Czekamy na stabilizacjê
    localparam S_STREAM_B0    = 1; // Wysy³amy dane z Batch 0 (valid_in = 1)
    localparam S_PROCESS_B0   = 2; // Czekamy na 100 iteracji Batch 0
    localparam S_UPDATE_ROI   = 3; // (Opcjonalnie: czas na update ROI wewn¹trz process_events)
    localparam S_STREAM_B1    = 4; // Wysy³amy dane z Batch 1
    localparam S_PROCESS_B1   = 5; // Czekamy na 100 iteracji Batch 1
    localparam S_DONE         = 6; // Koniec
    
    reg [3:0] state;
    reg [13:0] bram_addr_cnt; // Licznik adresu (do 5000)
    reg        raw_valid_in;  // Sygna³ valid przed opóŸnieniem
    reg        use_batch_1;   // MUX: 0 = Batch0, 1 = Batch1
    
    // Sygna³y podgl¹dowe z process_events (przez mark_debug)
    // Musimy wiedzieæ kiedy skoñczy³, ¿eby puœciæ kolejny batch.
    // Zak³adam, ¿e w process_events masz licznik iteracji dostêpny np. przez ILA,
    // ale FSM te¿ musi to wiedzieæ. 
    // Rozwi¹zanie: Dodamy prosty licznik czasu tutaj lub za³o¿ymy, ¿e process_events
    // ma wyjœcie 'done_batch' (lub iter_cnt).
    
    // *Dla uproszczenia tutaj u¿ywam licznika czasowego na "oko" lub sygna³u debug*
    // W idealnym œwiecie process_events powinien wystawiæ flagê "READY_FOR_NEXT_BATCH".
    reg [31:0] wait_cnt; 
    localparam WAIT_CYCLES = 32'd2000000; // Czas na 100 iteracji (bezpieczny margines)

    always @(posedge pl_clk) begin
        if (sys_rst) begin
            state <= S_STARTUP;
            bram_addr_cnt <= 0;
            raw_valid_in <= 0;
            use_batch_1 <= 0;
            wait_cnt <= 0;
        end else begin
            case (state)
                S_STARTUP: begin
                    // Czekamy chwilê po resecie
                    if (wait_cnt < 1000) wait_cnt <= wait_cnt + 1;
                    else begin
                        state <= S_STREAM_B0;
                        bram_addr_cnt <= 0;
                        use_batch_1 <= 0;
                    end
                end

                // --- BATCH 0 ---
                S_STREAM_B0: begin
                    // Symulujemy to co robi³ tb_load_events:
                    // Wysy³amy 5000 próbek, jedna po drugiej co cykl zegara.
                    if (bram_addr_cnt < BATCH_SIZE) begin
                        raw_valid_in <= 1;          // Odpalamy valid
                        bram_addr_cnt <= bram_addr_cnt + 1; // Inkrementujemy adres
                    end else begin
                        raw_valid_in <= 0;          // Koniec batcha
                        wait_cnt <= 0;
                        state <= S_PROCESS_B0;
                    end
                end

                S_PROCESS_B0: begin
                    // Czekamy a¿ process_events przemieli Batch 0 (100 iteracji)
                    // Tutaj normalnie sprawdzalibyœmy iter_cnt z process_events.
                    // Dajmy mu czas (np. 0.5 sekundy / odpowiedni¹ liczbê cykli).
                    if (wait_cnt < WAIT_CYCLES) begin
                        wait_cnt <= wait_cnt + 1;
                    end else begin
                        // Koniec przetwarzania Batch 0.
                        // process_events zaktualizowa³ ROI.
                        state <= S_STREAM_B1;
                        bram_addr_cnt <= 0;
                        use_batch_1 <= 1; // Prze³¹czamy na BRAM 1
                    end
                end

                // --- BATCH 1 ---
                S_STREAM_B1: begin
                    // Wysy³amy dane z drugiej pamiêci
                    // process_events ODBIERZE to jako nowy wsad (valid_in znów pulsuje)
                    // i uruchomi event_filter_mem -> tSpan -> itd.
                    if (bram_addr_cnt < BATCH_SIZE) begin
                        raw_valid_in <= 1;
                        bram_addr_cnt <= bram_addr_cnt + 1;
                    end else begin
                        raw_valid_in <= 0;
                        wait_cnt <= 0;
                        state <= S_PROCESS_B1;
                    end
                end
                
                S_PROCESS_B1: begin
                    if (wait_cnt < WAIT_CYCLES) wait_cnt <= wait_cnt + 1;
                    else state <= S_DONE;
                end

                S_DONE: begin
                    // Koniec demo
                end
            endcase
        end
    end

    // =========================================================================
    // 3. PAMIÊCI I MUX DANYCH
    // =========================================================================
    
    wire [63:0] dout_b0;
    wire [63:0] dout_b1;
    reg  [63:0] mux_data_out;

    // Instancje BRAM (Latency = 2 cykle)
    batch_0 batch0 (
        .clka(pl_clk),
        .addra(bram_addr_cnt[12:0]),
        .douta(dout_b0)
    );

    batch_1 batch1 (
        .clka(pl_clk),
        .addra(bram_addr_cnt[12:0]),
        .douta(dout_b1)
    );

    // Wybór danych (Batch 0 lub Batch 1)
    // To dodaje 1 cykl opóŸnienia (rejestr)
    always @(posedge pl_clk) begin
        if (use_batch_1) mux_data_out <= dout_b1;
        else             mux_data_out <= dout_b0;
    end

    // Rozpakowanie danych do process_events
    wire [31:0] pe_t = mux_data_out[53:22];
    wire [10:0] pe_x = mux_data_out[21:11];
    wire [9:0]  pe_y = mux_data_out[10:1];
    wire        pe_p = mux_data_out[0];

    // =========================================================================
    // 4. SYNCHRONIZACJA VALID_IN
    // =========================================================================
    // BRAM Latency (2) + MUX Latency (1) = 3 cykle opóŸnienia danych.
    // Sygna³ raw_valid_in musi byæ opóŸniony o tyle samo, ¿eby trafiæ w dane.
    
    reg val_d1, val_d2, val_d3;
    always @(posedge pl_clk) begin
        val_d1 <= raw_valid_in;
        val_d2 <= val_d1;
        val_d3 <= val_d2;
    end
    wire valid_in_synced = val_d3; 

    // =========================================================================
    // 5. INSTANCJA PROCESS EVENTS
    // =========================================================================
    wire flow_valid;
    process_events #(
        .BATCH_SIZE(BATCH_SIZE),
        .MAX_ITERATIONS(100)
    ) core (
        .clk(pl_clk),
        .rst(sys_rst),
        
        // Sterowanie z naszej maszyny stanów
        .valid_in(valid_in_synced), // To jest klucz! To "udaje" tb_load_events
        .t_in(pe_t),
        .x_in(pe_x),
        .y_in(pe_y),
        .p_in(pe_p),
        
        // ROI pocz¹tkowe (dla Batch 0)
        .roi_x_init(11'd115), 
        .roi_y_init(10'd29), 
        .roi_w(11'd40), 
        .roi_h(10'd40),
        .flow_valid_debug(flow_valid));
        
    ila_0 debug_ila(
    .clk(pl_clk),
    .probe0(flow_valid));

endmodule
