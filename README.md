# 🔢 4-bit ALU & Top-Level FPGA Design (VHDL)

A complete 4-bit Arithmetic Logic Unit (ALU) design implemented in VHDL and mapped to a top-level module for FPGA deployment on the **Altera Cyclone IV EP4CE115F29C7 (DE2-115)** development board.

---

## ✨ Features

* **4-bit Operations:**
  * **Arithmetic:** Addition (`ADD`), Subtraction (`SUB` via 2's complement), Multiplication (`MUL` 2x2-bit).
  * **Logic:** Bitwise `AND`, `OR`, and `NOT`.
  * **Comparison:** Magnitude evaluation (`A = B`, `A > B`, `A < B`).
* **Status Flags:** Carry Out (`cout`), Zero (`zero`), and Overflow (`overflow`).
* **FPGA Hardware Mapping:** Integrated with 11 toggle switches (`SW`) for input parameters and routed to 7-segment displays (`HEX`) and LEDs (`LEDR`) for real-time monitoring.
* **Modular Design:** Uses VHDL component packages and hierarchical structural instantiations.

---

## 🏗️ Project Architecture

* `top_level.vhd` – Main wrapper mapping hardware switches, 7-segment displays, and LEDs to the ALU core.
* `ula.vhd` – Top ALU module handling operation control, internal multiplexing, and flag generation.
* `ula_package.vhd` – Package header declaring component interfaces for modular inclusion.
* `somador_4bit.vhd` – 4-bit ripple-carry adder with overflow hardware detection logic.
* `somador_completo.vhd` – Fundamental 1-bit full adder logic unit.
* `multiplicador_2x2.vhd` – 2x2-bit array multiplier module.
* `comparador_4bit.vhd` – 4-bit magnitude comparator module.
* `*_tb.vhd` – Complete suite of VHDL testbenches for functional waveform verification.

---

## 🛠️ Hardware Mapping (DE2-115)

| Hardware Element | Pin / Group | Function |
| :--- | :--- | :--- |
| **Switches** | `SW[10..7]` | Operand A (4 bits) |
| | `SW[6..3]` | Operand B (4 bits) |
| | `SW[2..0]` | ALU Opcode (3 bits) |
| **Displays** | `HEX4` / `HEX2` | Displays Operand A / Operand B |
| | `HEX0` / `HEX6` | Displays Current Opcode / ALU Result |
| **LEDs** | `LEDR[0..2]` | Arithmetic Flags (`cout`, `zero`, `overflow`) |
| | `LEDR[3..5]` | Comparison Flags (`equ`, `grt`, `lst`) |

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
