# SWYNEX Task 2 – Write Verilog

## Project Overview

This project contains the Verilog RTL implementation and testbench for the SWYNEX Task 2 digital controller.

The implemented combinational logic is:

```verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

The output is HIGH only when:
- `reset = 0`
- `enable = 1`
- `input_a = 1`
- `input_b = 1`

For all other binary input combinations, the output is LOW.

## Repository Structure

```text
SWYNEX-Task-2-Write-Verilog/
├── Documentation/
│   └── README.md
├── Evidence/
│   ├── simulation-console.png.jpeg
│   └── waveform.png.jpeg
├── Original_Inputs/
├── RTL/
│   └── digital_controller.v
├── Testbench/
│   └── digital_controller_tb.v
├── Verification/
└── README.md
```

## Simulation Evidence

### 1. Simulation Console Output

The screenshot below shows the simulation console output.

![Simulation Console Output](Evidence/simulation-console.png.jpeg)

### 2. Digital Controller Waveform

The waveform below shows the simulated input and output signals.

![Digital Controller Waveform](Evidence/waveform.png.jpeg)

## How to Run the Simulation

1. Open [EDA Playground](https://www.edaplayground.com/).
2. Select **Verilog** as the language.
3. Select **Icarus Verilog** as the simulator.
4. Paste `digital_controller.v` into the Design panel.
5. Paste `digital_controller_tb.v` into the Testbench panel.
6. Enable **Open EPWave after run**.
7. Click **Run** to view the simulation output and waveform.

## Verification

- The testbench checks all 16 binary input combinations.
- It includes additional simulation checks for unknown (`X`) and high-impedance (`Z`) propagation.
- The actual simulator results should be recorded in `Verification/validation-results.csv`.

## Evidence Files

The following screenshots are included in the `Evidence` folder:

- `simulation-console.png.jpeg`

- 
- `waveform.png.jpeg`

**Note:** GitHub displays the screenshots in this README only when both image files are uploaded to the `Evidence` folder with exactly these filenames.
