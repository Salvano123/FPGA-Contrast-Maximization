`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2025 21:09:31
// Design Name: 
// Module Name: tb_grad_calc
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


`timescale 1ns / 1ps

module tb_grad_calc;

    // --- 1. Sygna³y Testowe ---
    reg clk;
    reg rst;
    reg start_read;
    reg [31:0] stored_events;

    // Symulowane wyjœcia z BRAM (Wejœcia do UUT)
    reg [39:0] din_w0, din_w1, din_w2, din_w3;
    reg [39:0] din_dx0, din_dx1, din_dx2, din_dx3;
    reg [39:0] din_dy0, din_dy1, din_dy2, din_dy3;

    // Wyjœcia z UUT
    wire enb_out;
    wire [9:0] addrb_out;
    wire [63:0] grad_x;
    wire [63:0] grad_y;
    wire calc_done;

    // --- 2. Instancja UUT (grad_calc) ---
    grad_calc uut (
        .clk(clk),
        .rst(rst),
        .start_read(start_read),
        .stored_events(stored_events),
        
        .din_w0(din_w0), .din_w1(din_w1), .din_w2(din_w2), .din_w3(din_w3),
        .din_dx0(din_dx0), .din_dx1(din_dx1), .din_dx2(din_dx2), .din_dx3(din_dx3),
        .din_dy0(din_dy0), .din_dy1(din_dy1), .din_dy2(din_dy2), .din_dy3(din_dy3),
        
        .enb_out(enb_out),
        .addrb_out(addrb_out),
        .grad_x(grad_x),
        .grad_y(grad_y),
        .calc_done(calc_done)
    );

    // --- 3. Generator Zegara ---
    always #5 clk = ~clk; // 100 MHz

    // --- 4. Symulacja Pamiêci BRAM (Latency = 2) ---
    // Tworzymy prosty potok, który zwraca dane 2 cykle po otrzymaniu adresu
    // Dla testu zwracamy sta³e, znane wartoœci, ¿eby ³atwo policzyæ wynik.
    
    // Wartoœci testowe:
    // W (Waga) = 100 (na wszystkich bankach)
    // dX (Pochodna) = 2 (na wszystkich bankach)
    // I_mean bêdzie bliskie 0 (dla ma³ej liczby stored_events i du¿ej sta³ej N)
    // Oczekiwany przyrost w akumulatorze co cykl ? (100 - 0) * 2 = 200.
    
    reg [9:0] pipeline_addr_d1, pipeline_addr_d2;
    reg       pipeline_en_d1, pipeline_en_d2;

    always @(posedge clk) begin
        // Przesuwanie adresu przez 2 cykle (symulacja opóŸnienia RAM)
        pipeline_addr_d1 <= addrb_out;
        pipeline_addr_d2 <= pipeline_addr_d1;
        
        pipeline_en_d1   <= enb_out;
        pipeline_en_d2   <= pipeline_en_d1;
        
        // Wystawianie danych na wyjœcie (gdy enable z opóŸnienia jest 1)
        if (pipeline_en_d2) begin
            // Tutaj mo¿emy daæ ró¿ne wartoœci w zale¿noœci od adresu (pipeline_addr_d2)
            // Dla uproszczenia dajemy sta³e wartoœci dla adresów < 10 (nasz zakres testowy)
            if (pipeline_addr_d2 <= 10) begin
                din_w0 <= 40'd100; din_w1 <= 40'd100; din_w2 <= 40'd100; din_w3 <= 40'd100;
                din_dx0 <= 40'd2;  din_dx1 <= 40'd2;  din_dx2 <= 40'd2;  din_dx3 <= 40'd2;
                din_dy0 <= 40'd3;  din_dy1 <= 40'd3;  din_dy2 <= 40'd3;  din_dy3 <= 40'd3;
            end else begin
                // Zera dla reszty pamiêci
                din_w0 <= 0; din_w1 <= 0; din_w2 <= 0; din_w3 <= 0;
                din_dx0 <= 0; din_dx1 <= 0; din_dx2 <= 0; din_dx3 <= 0;
                din_dy0 <= 0; din_dy1 <= 0; din_dy2 <= 0; din_dy3 <= 0;
            end
        end else begin
            // BRAM trzyma ostatni¹ wartoœæ lub wystawia X, dajmy 0 dla czystoœci
             din_w0 <= 0; // itd...
        end
    end

    // --- 5. Procedura Testowa ---
    initial begin
        $display("=== Start Testu grad_calc ===");
        clk = 0;
        rst = 1;
        start_read = 0;
        stored_events = 10; // Testujemy na 10 zdarzeniach (adresy 0..9)
        // ALE: Twój FSM w grad_calc iteruje ZAWSZE do MEM_SIZE (1024).
        // Wiêc stored_events wp³ywa tu tylko na obliczenie I_mean.
        // Przy N=43200 i stored=10, I_mean ? 0.
        
        #100;
        rst = 0;
        #20;
        
        // Start obliczeñ
        $display("Wystawiam start_read...");
        @(posedge clk);
        start_read = 1;
        @(posedge clk);
        start_read = 0;
        
        // Czekamy na zakoñczenie
        // FSM iteruje 1024 cykle + latencja potoku
        wait(calc_done == 1);
        
        $display("=== Obliczenia zakonczone ===");
        
        // Tutaj w symulatorze sprawdŸ wartoœci wewnêtrznych akumulatorów
        // np. accumulated_sum_w0_dx
        //
        // Oczekiwana wartoœæ w jednym akumulatorze:
        // Liczba próbek "niezerowych" = 10 (adresy 1..10, bo FSM w Twoim kodzie zaczyna od 1?)
        // SprawdŸmy FSM w grad_calc: 
        //   start: addrb_out <= 0;
        //   loop:  addrb_out <= addr_read_reg + 1; (czyli 1, 2, ..., 1023)
        //   Wiêc czytamy adres 0 tylko przez 1 cykl, a potem 1..1023.
        //
        // Testbench wystawia dane 100 i 2 dla adresów <= 10.
        // Czyli mamy 11 próbek (adresy 0, 1, ..., 10).
        //
        // Diff = 100 - 0 = 100.
        // Prod = 100 * 2 = 200.
        // Suma = 11 * 200 = 2200.
        
        $display("Sprawdz waveform. Oczekiwana suma w akumulatorach dla pierwszych 11 próbek to ok. 2200.");
        $finish;
    end

endmodule