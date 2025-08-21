function [signal_passband, noisy_signal_IQ] = PSK_modulation_with_AWGN(M, N, fc, fs, SNR)
    % M: Modulation order (e.g., 4 for QPSK, 8 for 8-PSK)
    % N: Number of symbols to transmit
    % fc: Carrier frequency
    % fs: Sampling frequency
    % SNR: Signal-to-noise ratio in dB
    
    % Generate random data symbols
    data_symbols = randi([0 M-1], 1, N);
    
    % PSK phase angles
    phase_angles = 2 * pi * data_symbols / M;
    
    % Baseband I and Q components
    signal_IQ.I = cos(phase_angles);
    signal_IQ.Q = sin(phase_angles);
    
    % Calculate noise power for the desired SNR
    noise_power = 10^(-SNR/10);
    
    % Add AWGN to the baseband I and Q components
    noisy_I = signal_IQ.I + sqrt(noise_power/2) * randn(size(signal_IQ.I));
    noisy_Q = signal_IQ.Q + sqrt(noise_power/2) * randn(size(signal_IQ.Q));
    
    % Store noisy baseband signal as complex representation
    noisy_signal_IQ = complex(noisy_I, noisy_Q);
    
    % Time vector
    t = (0:N-1) / fs;
    
    % Generate passband signal
    signal_passband = signal_IQ.I .* cos(2 * pi * fc * t) - signal_IQ.Q .* sin(2 * pi * fc * t);
    
    % Plot original and noisy signal space (constellation)
    figure;
    subplot(1, 2, 1);
    scatter(signal_IQ.I, signal_IQ.Q, 'filled');
    title([num2str(M) '-PSK Constellation (Original)']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    axis square;
    
    subplot(1, 2, 2);
    scatter(noisy_I, noisy_Q, 'filled');
    title([num2str(M) '-PSK Constellation with AWGN']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    axis square;
end
