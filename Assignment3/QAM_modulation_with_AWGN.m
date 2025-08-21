function [signal_passband, noisy_signal_IQ] = QAM_modulation_with_AWGN(M, N, fc, fs, SNR)
    % M: Modulation order (e.g., 16 for 16-QAM, 64 for 64-QAM, etc.)
    % N: Number of symbols to transmit
    % fc: Carrier frequency (for passband signal)
    % fs: Sampling frequency
    % SNR: Signal-to-noise ratio in dB for AWGN
    % Generates QAM modulated signal with AWGN added
    
    % Generate random data symbols
    data = randi([0 M-1], N, 1);
    
    % QAM constellation: Gray coding for QAM symbols
    k = log2(M);  % Bits per symbol
    I_values = -(sqrt(M)-1):2:(sqrt(M)-1);  % In-phase levels
    Q_values = -(sqrt(M)-1):2:(sqrt(M)-1);  % Quadrature levels
    [I_grid, Q_grid] = meshgrid(I_values, Q_values);
    constellation = I_grid(:) + 1j * Q_grid(:);  % Generate complex constellation points
    
    % Normalize the average power of the constellation to 1
    constellation = constellation / sqrt(mean(abs(constellation).^2));
    
    % Map data symbols to constellation points
    signal_IQ = constellation(data + 1);
    
    % Add AWGN to the baseband signal
    noise_power = 10^(-SNR/10);  % Calculate noise power from SNR
    noisy_signal_IQ = signal_IQ + sqrt(noise_power/2) * (randn(size(signal_IQ)) + 1j * randn(size(signal_IQ)));
    
    % Time vector for passband signal
    t = (0:N-1) / fs;  % Time vector based on sampling frequency
    
    % Passband modulation (I*cos(2*pi*fc*t) - Q*sin(2*pi*fc*t))
    signal_passband = real(signal_IQ) .* cos(2 * pi * fc * t)' - imag(signal_IQ) .* sin(2 * pi * fc * t)';
    
    % Plot original and noisy signal space representation (constellation)
    figure;
    subplot(1, 2, 1);
    scatter(real(signal_IQ), imag(signal_IQ), 'filled');
    title([num2str(M) '-QAM Constellation (Original)']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    axis square;
    
    subplot(1, 2, 2);
    scatter(real(noisy_signal_IQ), imag(noisy_signal_IQ), 'filled');
    title([num2str(M) '-QAM Constellation with AWGN']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    axis square;
end
