import os
def create_single_batch_coe(input_filename, output_filename, batch_size=5000):
    print(f"Przetwarzanie pliku: {input_filename}...")

    try:
        with open(input_filename, 'r') as f_in:
            lines = f_in.readlines()
    except FileNotFoundError:
        print(f"Błąd: Nie znaleziono pliku {input_filename}")
        return

    # Filtrowanie pustych linii
    valid_lines = [line.strip() for line in lines if len(line.strip().split()) == 4]

    if len(valid_lines) < batch_size:
        print(f"Ostrzeżenie: Plik zawiera tylko {len(valid_lines)} poprawnych linii (mniej niż wymagane {batch_size}).")
        batch_lines = valid_lines
    else:
        print(f"Pobieranie pierwszych {batch_size} zdarzeń...")
        batch_lines = valid_lines[5000:10000]

    with open(output_filename, 'w') as f_out:
        # Nagłówek pliku COE
        f_out.write("memory_initialization_radix=16;\n")
        f_out.write("memory_initialization_vector=\n")

        count = 0
        for i, line in enumerate(batch_lines):
            parts = line.split()

            # Parsowanie: t, x, y, p
            try:
                t = int(parts[0])
                x = int(parts[1])
                y = int(parts[2])
                p = int(parts[3])

                # Sklejanie do 54 bitów:
                # T (32 bity) | X (11 bitów) | Y (10 bitów) | P (1 bit)
                # Struktura: [53:22] | [21:11] | [10:1] | [0]
                data_val = (t << 22) | (x << 11) | (y << 1) | p

                # Formatowanie do 14 znaków HEX (14 * 4 = 56 bitów, pokrywa 54)
                hex_str = "{0:014X}".format(data_val)

                # Zapis: przecinek na końcu linii, średnik tylko przy OSTATNIEJ linii
                if i == len(batch_lines) - 1:
                    f_out.write(hex_str + ";")
                else:
                    f_out.write(hex_str + ",\n")

                count += 1

            except ValueError:
                print(f"Błąd formatu w linii: {line}")
                continue

    print(f"Sukces! Zapisano {count} zdarzeń do pliku {output_filename}")


# --- Uruchomienie ---
# Upewnij się, że plik 'all_events.txt' istnieje i zawiera dane, które wkleiłeś
create_single_batch_coe(ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events_micro_sec.txt"), 'batch1.coe', batch_size=5000)