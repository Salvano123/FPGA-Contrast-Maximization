import os
def sec_to_ms (path_to_input_file, path_to_output_file):
    with open(path_to_input_file, "r") as infile, open(path_to_output_file, "w") as outfile:
        for line in infile:
            parts = line.strip().split()
            if len(parts) == 4:
                # Zamiana czasu: sekundy -> mikrosekundy (int)
                seconds = float(parts[0])
                microseconds = int(round(seconds * 1_000_000))
                # Składanie nowej linii
                new_line = f"{microseconds} {parts[1]} {parts[2]} {parts[3]}\n"
                outfile.write(new_line)

input_path = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events.txt")
output_path = ros.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "Shapes_Translation", "events_micro_sec.txt")

def main():
    sec_to_ms(input_path, output_path)

if __name__ == "__main__":
    main()