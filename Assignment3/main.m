% Parameters
N = 1000;           % Number of symbols
fc = 1e3;          % Carrier frequency
fs = 200e3;         % Sampling frequency
SNR = 22;           % Signal to Noise ratio        

% 2,4,8-PAM
[signal_passband_2PAM, signal_IQ_2PAM] = PAM_modulation(2, N, fc, fs);
[signal_passband_4PAM, signal_IQ_4PAM] = PAM_modulation(4, N, fc, fs);
[signal_passband_8PAM, signal_IQ_8PAM] = PAM_modulation(8, N, fc, fs);

% QPSK, 8-PSK, 16-PSK
[signal_passband_QPSK, signal_IQ_QPSK] = PSK_modulation(4, N, fc, fs);
[signal_passband_8PSK, signal_IQ_8PSK] = PSK_modulation(8, N, fc, fs);
[signal_passband_16PSK, signal_IQ_16PSK] = PSK_modulation(16, N, fc, fs);

% 4,16,64-QAM
[signal_passband_4QAM, signal_IQ_4QAM] = QAM_modulation(4, N, fc, fs);
[signal_passband_16QAM, signal_IQ_16QAM] = QAM_modulation(16, N, fc, fs);
[signal_passband_64QAM, signal_IQ_64QAM] = QAM_modulation(64, N, fc, fs);


% with AWGN
% 2,4,8-PAM
[signal_passband_2_PAM, noisy_signal_IQ_2PAM] = PAM_modulation_with_AWGN(2, N, fc, fs, SNR);
[signal_passband_4_PAM, noisy_signal_IQ_4PAM] = PAM_modulation_with_AWGN(4, N, fc, fs, SNR);
[signal_passband_8_PAM, noisy_signal_IQ_8PAM] = PAM_modulation_with_AWGN(8, N, fc, fs, SNR);

% QPSK, 8-PSK, 16-PSK
[signal_passband_4_PSK, noisy_signal_IQ_4PSK] = PSK_modulation_with_AWGN(4, N, fc, fs, SNR);
[signal_passband_8_PSK, noisy_signal_IQ_8PSK] = PSK_modulation_with_AWGN(8, N, fc, fs, SNR);
[signal_passband_16_PSK, noisy_signal_IQ_16PSK] = PSK_modulation_with_AWGN(16, N, fc, fs, SNR);

% 4,16,64-QAM
[signal_passband_4Q, noisy_signal_IQ_4QAM] = QAM_modulation_with_AWGN(4, N, fc, fs, SNR);
[signal_passband_16Q, noisy_signal_IQ_16Q] = QAM_modulation_with_AWGN(16, N, fc, fs, SNR);
[signal_passband_64Q, noisy_signal_IQ_64QAM] = QAM_modulation_with_AWGN(64, N, fc, fs, SNR);

MonteCarlo_simulation_AWGN();

