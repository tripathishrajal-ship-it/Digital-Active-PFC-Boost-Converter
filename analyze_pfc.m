%% Steady-State PFC Performance Analysis (t = 0.30s to 0.40s -> 5 cycles at 50 Hz)
t = out.vac_data.Time;
idx = (t >= 0.30) & (t <= 0.40);

v_ac = out.vac_data.Data(idx);
i_ac = out.iac_data.Data(idx);
v_dc = out.vdc_data.Data(idx);

%% 1. True RMS Voltage, Current, Active Power (P), Apparent Power (S), and Total PF
V_rms = sqrt(mean(v_ac.^2));
I_rms = sqrt(mean(i_ac.^2));
P_in  = mean(v_ac .* i_ac);       % True average active input power (W)
S_in  = V_rms * I_rms;            % Apparent input power (VA)
PF_total = P_in / S_in;           % True Total Power Factor

%% 2. FFT for Fundamental (50 Hz), Displacement PF, and Current THD
N = length(i_ac);
Fs = 1 / mean(diff(t(idx)));      % Sampling frequency (100 kHz)
f = (0:N-1) * (Fs / N);

V_fft = fft(v_ac) / N;
I_fft = fft(i_ac) / N;

[~, k1] = min(abs(f - 50));
V1_rms = abs(V_fft(k1)) * sqrt(2);
I1_rms = abs(I_fft(k1)) * sqrt(2);

theta1 = angle(V_fft(k1)) - angle(I_fft(k1));
DPF = cos(theta1);                % Displacement Power Factor

THD_i = sqrt(max(0, I_rms^2 - I1_rms^2)) / I1_rms;
THD_percent = THD_i * 100;

%% 3. Output Power, Voltage Ripple, and Efficiency
R_load = 46;                      % Match your load resistor value (Ohms)
V_dc_avg = mean(v_dc);
V_dc_ripple_pp = max(v_dc) - min(v_dc);
P_out = (V_dc_avg^2) / R_load;
Efficiency = (P_out / P_in) * 100;

%% 4. Display Results
fprintf('\n--- STEADY-STATE DIGITAL PFC RESULTS ---\n');
fprintf('AC Input Voltage (RMS)   : %.2f V\n', V_rms);
fprintf('AC Input Current (RMS)   : %.3f A\n', I_rms);
fprintf('Input Active Power (P)   : %.2f W\n', P_in);
fprintf('Input Apparent Power (S) : %.2f VA\n', S_in);
fprintf('Displacement PF (DPF)    : %.4f\n', DPF);
fprintf('Input Current THD        : %.2f %%\n', THD_percent);
fprintf('Total Power Factor (PF)  : %.4f\n', PF_total);
fprintf('Output DC Voltage (Avg)  : %.2f V (Ripple: %.2f V p-p)\n', V_dc_avg, V_dc_ripple_pp);
fprintf('Converter Efficiency     : %.2f %%\n', Efficiency);
