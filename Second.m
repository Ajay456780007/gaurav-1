% Extract numeric data from timeseries
Vin_data = Vin_abc.Data;
Iin_data = Iin_abc.Data;
Vout_data = Vout_abc.Data;
Iout_data = Iout_abc.Data;

% RMS calculation as before
Vin_rms = sqrt(mean(Vin_data .^ 2));
Iin_rms = sqrt(mean(Iin_data .^ 2));
Vout_rms = sqrt(mean(Vout_data .^ 2));
Iout_rms = sqrt(mean(Iout_data .^ 2));

% Instantaneous power per phase
Pin_abc = Vin_data .* Iin_data;
P_in_total = mean(sum(Pin_abc, 2));

Pout_abc = Vout_data .* Iout_data;
P_out_total = mean(sum(Pout_abc, 2));

% Apparent power
S_in = Vin_rms .* Iin_rms;
S_out = Vout_rms .* Iout_rms;

% Power factor approximation
PF_in = P_in_total / sum(S_in);
PF_out = P_out_total / sum(S_out);

time = Vin_abc.Time;
% Compute sampling frequency assuming "time" vector contains time steps
Fs = 1 / (time(2) - time(1));
N = size(Vin_data, 1);

% FFT for phase A voltage
Y = fft(Vin_data(:, 1));
P2 = abs(Y / N);
P1 = P2(1:floor(N / 2) + 1);
P1(2:end-1) = 2 * P1(2:end-1);

% THD calculation phase A
fundamental = P1(2);
harmonics = P1(3:end);
THD_phaseA = sqrt(sum(harmonics.^2)) / fundamental;
