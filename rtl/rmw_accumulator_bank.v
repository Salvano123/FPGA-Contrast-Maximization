`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Modu³: rmw_accumulator_bank
// Wersja: SHADOW CLEAR
// Opis:
//   - Port A: Odczyt dla RMW (normalnie) LUB Zapis zer (tryb czyszczenia)
//   - Port B: Zapis dla RMW (normalnie) LUB Odczyt dla Gradientu (normalnie)
//////////////////////////////////////////////////////////////////////////////////

module rmw_accumulator_bank
(
    input wire clk,
    input wire rst,

    // Interfejs wejœciowy z iwe_accumulator (RMW)
    input wire valid_in,
    input wire [9:0] addr_in,
    input wire [39:0] value_in,

    // Interfejs do Portu B (do odczytu przez grad_calc)
    input wire clkb,
    input wire enb,
    input wire [9:0] addrb,
    
    output wire [39:0] doutb
);

    // --- Etapy Potoku RMW ---
    reg [9:0] s_read_addr;
    reg [39:0] s_read_data_op;
    reg                  s_read_valid;
    reg [9:0] s_calc_addr;
    reg [39:0] s_calc_result; 
    reg                  s_calc_valid;
    reg [9:0] s_write_addr;
    reg [39:0] s_write_result; 
    reg                  s_write_valid;
    wire [39:0] dout_bram;
    
    // --- Logika Przekazywania (Forwarding) ---
    wire [39:0] fwd_data;
    wire [39:0] modified_data;
    wire collision_calc = (s_read_addr == s_calc_addr) && s_read_valid && s_calc_valid;
    wire collision_write = (s_read_addr == s_write_addr) && s_read_valid && s_write_valid;
    
    assign fwd_data = (collision_calc) ? s_calc_result :
                      (collision_write)? s_write_result :
                                          dout_bram;
                                          
    assign modified_data = fwd_data + s_read_data_op;

    // --- Rejestr Przesuwny Potoku ---
    always @(posedge clk) begin
        if (rst) begin
            s_read_valid  <= 1'b0;
            s_calc_valid  <= 1'b0;
            s_write_valid <= 1'b0;
            s_read_addr <= 0; s_read_data_op <= 0;
            s_calc_addr <= 0; s_calc_result  <= 0;
            s_write_addr <= 0; s_write_result <= 0;
        end else begin
            // S_READ
            s_read_addr    <= addr_in;
            s_read_data_op <= value_in;
            s_read_valid   <= valid_in;
            // S_CALC
            s_calc_addr    <= s_read_addr;
            s_calc_result  <= modified_data;
            s_calc_valid   <= s_read_valid;
            // S_WRITE
            s_write_addr   <= s_calc_addr;
            s_write_result <= s_calc_result;
            s_write_valid  <= s_calc_valid;
        end
    end

    // =========================================================================
    // LOGIKA "SHADOW CLEAR"
    // =========================================================================
    
    // 1. Œledzenie Portu B (Odczytu)
    // Rejestrujemy adres i sygna³ enable z Portu B z poprzedniego cyklu.
    // Dziêki temu wiemy, któr¹ komórkê w³aœnie odczyta³ grad_calc.
    reg [9:0] addrb_prev;
    reg       enb_prev;

    always @(posedge clk) begin
        if (rst) begin
            addrb_prev <= 0;
            enb_prev   <= 0;
        end else begin
            addrb_prev <= addrb;
            enb_prev   <= enb;
        end
    end

    // 2. Aktywacja Czyszczenia
    // Czyœcimy tylko wtedy, gdy:
    // a) Jesteœmy w trybie liczenia gradientu (clear_mem_mode = 1)
    // b) W poprzednim cyklu nast¹pi³ odczyt (enb_prev = 1)
    wire shadow_clear_active =  enb_prev;

    // --- Konfiguracja Portu A ---
    // Normalnie: Odczyt dla RMW.
    // Shadow Clear: Zapis ZERA pod adres, który w³aœnie odczytano na B.
    
    wire [9:0] bram_addra;
    wire       bram_ena;
    wire       bram_wea;   
    wire [39:0] bram_dina; 

    // MUX Adresu A
    assign bram_addra = (shadow_clear_active) ? addrb_prev : addr_in;
    
    // MUX Enable A
    assign bram_ena   = valid_in | shadow_clear_active;
    
    // Write Enable A (Piszemy tylko przy czyszczeniu)
    assign bram_wea   = shadow_clear_active;
    
    // Data In A (Zawsze zero przy czyszczeniu)
    assign bram_dina  = 40'b0;


    // --- Konfiguracja Portu B (Bez zmian wzglêdem orygina³u) ---
    // S³u¿y do zapisu RMW (priorytet) lub odczytu Gradientu.
    
    wire        bram_web_internal   = s_write_valid;
    wire [9:0]  bram_addrb_internal = s_write_addr;
    wire [39:0] bram_dinb_internal  = s_write_result;

    wire        bram_enb_final;
    wire        bram_web_final;
    wire [9:0]  bram_addrb_final;
    wire [39:0] bram_dinb_final;

    assign bram_enb_final   = s_write_valid | enb;
    assign bram_web_final   = s_write_valid; // Piszemy tylko przy RMW
    
    assign bram_addrb_final = (s_write_valid) ? bram_addrb_internal : addrb;
    assign bram_dinb_final  = (s_write_valid) ? bram_dinb_internal : 40'b0;

    // --- Instancja BRAM ---
    bilinear_voting_weights_bram bram_inst (
      .clka(clk),
      // Port A:
      .ena(bram_ena),
      .wea(bram_wea),       // <-- Sterujemy zapisem A
      .addra(bram_addra),
      .dina(bram_dina),     // <-- Wpisujemy zera
      .douta(dout_bram),
        
      // Port B:
      .clkb(clkb),
      .enb(bram_enb_final),
      .web(bram_web_final),
      .addrb(bram_addrb_final),
      .dinb(bram_dinb_final),
      .doutb(doutb)       
    );

endmodule