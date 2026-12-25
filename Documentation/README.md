# SWYNEX Task 2 – Write Verilog

## Project overview
This repository contains a Verilog RTL implementation and a testbench for the
fictional digital controller in the supplied SWYNEX Task 2 practice materials.

The supplied practice data contains 16 binary cases. In those cases, the
output is HIGH only for `reset=0, enable=1, input_a=1, input_b=1` (case T08).
The RTL below implements that truth table.

## Repository structure

```text
SWYNEX-Task-2-Write-Verilog/
├── Original_Inputs/
│   ├── task-brief.pdf
│   ├── learning-guide.pdf
│   ├── submission-checklist.pdf
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
├── RTL/
│   └── digital_controller.v
├── Testbench/
│   └── digital_controller_tb.v
├── Verification/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   ├── validation-template.csv
│   └── validation-results.csv
├── Documentation/
│   └── README.md
└── Evidence/
    └── (add your actual simulator output and waveform screenshots here)
```

## Logic implemented

```verilog
assign output_y = (~reset) & enable & input_a & input_b;
```

- `reset=0`: controller is not in reset.
- `enable=1`: controller is enabled.
- `input_a=1` and `input_b=1`: both input conditions are true.
- `output_y` becomes 1 only when all four conditions above are satisfied.
- For every other binary combination in the supplied practice data, output is 0.

## Run the simulation with EDA Playground

1. Open https://www.edaplayground.com/.
2. Select **Verilog** as the language.
3. Select **Icarus Verilog** as the simulator.
4. Paste `RTL/digital_controller.v` into the design/source panel.
5. Paste `Testbench/digital_controller_tb.v` into the testbench panel.
6. Enable **Open EPWave after run** (wording may vary).
7. Click **Run**. The testbench writes `digital_controller.vcd`.
8. Review the console for the PASS/FAIL messages and open EPWave to inspect signals.

The testbench checks all 16 binary combinations and includes two additional
simulation-only checks for X and Z propagation. X/Z checks are not additional
rows in the supplied binary practice dataset and do not represent physical
hardware fault testing.

## Validation and evidence

- `Verification/validation-results.csv` is intentionally a blank working log.
- Fill in observed values and PASS/FAIL only after running the HDL simulation.
- Save your actual simulator console screenshot and waveform screenshot in `Evidence/`.
- Do not claim simulation passed or add fabricated screenshots unless you have
  run the simulator and captured the real output.

## Notes
The practice data and task documents in `Original_Inputs/` are included unchanged
from the provided `task_2.zip`. The copies in `Verification/` are provided for
convenient working use. This repository is a starter submission package; add
your actual run evidence and complete the validation log before final submission.
