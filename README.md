# week5-mealy-moore-sequence-detector
Week 5 HDL project implementing Mealy and Moore finite state machine sequence detectors for pattern 1011 with overlapping detection, Verilog testbench verification, and simulation waveform analysis.
# Week 5: Mealy vs. Moore Sequence Detector (Pattern 1011)

## Project Overview
This project implements Mealy and Moore Finite State Machine (FSM) sequence detectors to detect the serial bit pattern `1011`, including overlapping pattern detection, using Verilog HDL.

## 1. Mealy Sequence Detector

- Implemented using behavioral Verilog.
- Uses state and current input to generate the detection output.
- Detects the pattern `1011`.
- Supports overlapping sequence detection.
- Produces output when the final bit of the pattern is received.

## 2. Moore Sequence Detector

- Implemented using behavioral Verilog.
- Uses a dedicated detection state (`S4`).
- Output depends only on the current state.
- Detects the same `1011` pattern with overlapping support.
- Output appears after entering the detection state.

## 3. FSM State Design

### Mealy Detector
- `S0` - Initial state
- `S1` - Detected `1`
- `S2` - Detected `10`
- `S3` - Detected `101`

### Moore Detector
- `S0` - Initial state
- `S1` - Detected `1`
- `S2` - Detected `10`
- `S3` - Detected `101`
- `S4` - Detected `1011`

## 4. Mealy vs. Moore Comparison

| Feature | Mealy FSM | Moore FSM |
|---|---|---|
| Output depends on | State and input | Current state |
| Detection output | On final input bit | After entering detection state |
| Detection latency | Earlier | One clock edge later |

## 5. Testbench Verification

The testbench verifies:
- Active-low reset initialization.
- Deterministic input sequence `1011011`.
- Overlapping detection of pattern `1011`.
- Additional random serial input sequence.
- Mealy and Moore output timing comparison.

Expected detections for `1011011`:
- Mealy: 2 detection pulses.
- Moore: 2 detection pulses.

## 6. Simulation Tools

- EDA Playground
- Icarus Verilog
- EPWave
- VCD waveform generation

## 7. Project Files

| File | Description |
|---|---|
| `design.sv` | Mealy and Moore FSM modules |
| `testbench.sv` | Testbench and input
