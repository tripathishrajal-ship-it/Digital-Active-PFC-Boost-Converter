
# Closed-Loop Digital Active Power Factor Correction (PFC) Boost Converter

A 20 kHz Continuous Conduction Mode (CCM) boost PFC converter modeled and simulated in **MATLAB / Simulink (Simscape Electrical)** to regulate a 24 V RMS (50 Hz) AC input to a 48 V DC output bus while achieving near-unity power factor.

## Control Architecture
* **Topology:** Full-bridge diode rectifier followed by a CCM boost stage ($L = 2\text{ mH}$, $C_{\text{out}} = 1000\ \mu\text{F}$, $R_{\text{load}} = 46\ \Omega$).
* **Dual-Loop Digital Control (20 kHz):**
  * **Outer Voltage Loop:** Discrete PI controller regulating $V_{\text{dc}}$ at 48 V.
  * **Inner Current Loop:** Discrete PI controller tracking a rectified sinusoidal reference ($|\sin(\omega t)|$) with Zero-Order Hold sampling and $z^{-1}$ unit-delay algebraic loop decoupling.
* **Solver Configuration:** Local Backward Euler fixed-step solver ($1\ \mu\text{s}$) for switching stability.

## Steady-State Simulation Results ($t = 0.30\text{ s}$ to $0.40\text{ s}$)
| Performance Metric | Measured Value |
| :--- | :--- |
| **AC Input Voltage (RMS)** | 24.00 V (50 Hz) |
| **AC Input Current (RMS)** | 2.434 A |
| **Input Active Power ($P$)** | 57.83 W |
| **Input Apparent Power ($S$)** | 58.41 VA |
| **Displacement Power Factor (DPF)** | 0.9979 |
| **Input Current THD** | 12.69 % |
| **Total Power Factor (PF)** | **0.9900** |
| **Output DC Voltage ($V_{\text{dc}}$)** | **47.99 V** (3.53 V p-p ripple) |
| **Converter Efficiency ($\eta$)** | **86.58 %** |

## How to Run
1. Open `Boost_Converter_closedloop2.slx` in MATLAB/Simulink and click **Run** (`Stop Time = 0.4 s`) to log steady-state waveforms (`out.vac_data`, `out.iac_data`, `out.vdc_data`).
2. Run `analyze_pfc.m` in the MATLAB Command Window to compute RMS values, FFT harmonics, THD, Power Factor, and efficiency.
