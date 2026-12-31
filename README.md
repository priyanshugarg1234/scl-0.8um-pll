# 40 MHz Charge-Pump PLL – Transistor Level to GDSII (SCL 0.8 µm)

## 📌 Project Overview

This project is a **transistor-level charge-pump PLL** in the **SCL 0.8 µm CMOS (CP8D)** process, taken from schematic to a DRC-clean, LVS-matched GDSII layout using only **open-source EDA tools**. It multiplies a 5 MHz reference by 8 to generate 40 MHz. There is no RTL and there are no standard cells.

<p align="center">
  <img src="images/block_diagram.png" width="800"/>
</p>

---

## 🚀 Design Flow

* Transistor-level schematics (Xschem)
* Pre-layout simulation (ngspice)
* Layout generation (Python + KLayout)
* DRC and LVS with the SCL rule decks (KLayout)
* Parasitic capacitance extraction (Magic)
* Second LVS check (netgen)
* Post-layout simulation at five corners (ngspice)

---

## 🧩 Circuit Blocks

| Block | Design |
| ----- | ------ |
| Phase-frequency detector | 9 NAND gates and 3 inverters, delayed reset |
| Charge pump | 10 µA, source-switched |
| Loop filter | 32 kΩ n-well resistor, 66 pF and 4 pF NMOS gate capacitors |
| VCO | 5-stage current-starved ring oscillator |
| Divider | Divide-by-8, three static C²MOS flip-flops |
| Output buffer | Two inverters |

---

## 📷 Circuit Schematics

Transistor sizes are W/L in µm.

### Phase-Frequency Detector

<p align="center">
  <img src="images/circuits/pfd.png" width="800"/>
</p>

### NAND Gates (Transistor Level)

<p align="center">
  <img src="images/circuits/nand_gates.png" width="850"/>
</p>

### Charge Pump

<p align="center">
  <img src="images/circuits/charge_pump.png" width="700"/>
</p>

### Loop Filter

<p align="center">
  <img src="images/circuits/loop_filter.png" width="650"/>
</p>

### Voltage-Controlled Oscillator

<p align="center">
  <img src="images/circuits/vco.png" width="900"/>
</p>

### Divider Flip-Flop

<p align="center">
  <img src="images/circuits/toggle_flip_flop.png" width="950"/>
</p>

These diagrams are drawn by `scripts/draw_circuits.py`, which checks each transistor's size and nets against `scripts/circuits.py` (gate count only for the detector). The simulated schematics are the Xschem files in `xschem/`.

---

## 📊 Results

Simulation results, not silicon measurements.

### Nominal Corner (27 °C, 5 V)

| Parameter | Schematic | Post-layout |
| --------- | --------- | ----------- |
| Output frequency | 40.00 MHz | 40.00 MHz |
| Lock time (within 1 %) | 17.2 µs | 19.9 µs |
| Control voltage | 2.39 V | 2.69 V |
| Power | 3.8 mW | 4.8 mW |

### Post-Layout Corners

| Corner | Condition | Output | Lock time |
| ------ | --------- | ------ | --------- |
| NOM | 27 °C, 5.0 V | 40.00 MHz | 19.9 µs |
| SLOW | 85 °C, 4.5 V | 40.05 MHz* | 24.8 µs |
| FAST | −20 °C, 5.5 V | 40.00 MHz | 16.9 µs |
| SLOWFAST | 27 °C, 5.0 V | 40.03 MHz* | 23.4 µs |
| FASTSLOW | 27 °C, 5.0 V | 40.01 MHz | 19.2 µs |

\* Still settling when the 30 µs simulation ended.

At the nominal corner it also locks from 16 to 80 MHz with a 2 to 10 MHz reference.

### Physical Verification

| Check | Result |
| ----- | ------ |
| DRC (SCL KLayout deck) | 0 violations |
| LVS (SCL KLayout deck) | Match |
| LVS (Magic extraction + netgen) | Match |
| Core size | 530 µm × 470 µm, 219 transistors |

---

## 📷 Lock Waveforms

<p align="center">
  <img src="images/pll_lock.png" width="800"/>
</p>

## 📷 VCO Tuning Curves

<p align="center">
  <img src="images/vco_tuning.png" width="800"/>
</p>

## 📷 Layout

<p align="center">
  <img src="images/pll_layout.png" width="700"/>
</p>

---

## 🛠 Tools Used

* Xschem, ngspice, KLayout, Magic, netgen
* Python (KLayout and NumPy)
* Ubuntu 24.04

---

##  Limitations

* Phase noise, random jitter and device mismatch are not simulated
* The post-layout netlist has capacitance but no wiring resistance
* No pad frame or ESD protection, and not fabricated

---



---

## 👨‍💻 Author

**Priyanshu Garg**
Electronics & Communication Engineering
JIIT Noida

🔗 GitHub: https://github.com/priyanshugarg1234
