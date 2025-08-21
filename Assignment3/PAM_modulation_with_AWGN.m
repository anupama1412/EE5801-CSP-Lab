function [signal_passband, noisy_signal_IQ] = PAM_modulation_with_AWGN(M, N, fc, fs, SNR)
    % M: Modulation order (e.g., 2 for 2-PAM, 4 for 4-PAM)
    % N: Number of symbols to transmit
    % fc: Carrier frequency
    % fs: Sampling frequency
    % SNR: Signal-to-noise ratio in dB
    
    % Generate random data symbols
    data_symbols = randi([0 M-1], 1, N);
    
    % PAM symbols (Gray coding)
    pam_symbols = 2*data_symbols - (M-1);  % Convert symbols to amplitude levels
    
    % Time vector
    t = (0:N-1) / fs;
    
    % Generate passband signal
    signal_passband = pam_symbols .* cos(2 * pi * fc * t);
    
    % Calculate noise power for the desired SNR
    noise_power = 10^(-SNR/10);
    
    % Add AWGN to the in-phase component only
    noisy_I = pam_symbols + sqrt(noise_power/2) * randn(size(pam_symbols));
    noisy_Q = zeros(size(pam_symbols));  % No quadrature component for PAM
    
    % Store noisy baseband signal as complex representation
    noisy_signal_IQ = complex(noisy_I, noisy_Q);
    
    % Plot original and noisy signal space (constellation)
    figure;
    subplot(1, 2, 1);
    scatter(pam_symbols, zeros(size(pam_symbols)), 'filled');
    title([num2str(M) '-PAM Constellation (Original)']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    
    subplot(1, 2, 2);
    scatter(noisy_I, noisy_Q, 'filled');
    title([num2str(M) '-PAM Constellation with AWGN']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    
end
