function [signal_passband, signal_IQ] = QAM_modulation(M, N, fc, fs)
    % M: Modulation order (e.g., 16 for 16-QAM, 64 for 64-QAM, etc.)
    % N: Number of symbols to transmit
    % fc: Carrier frequency (for passband signal)
    % fs: Sampling frequency
    % Generates QAM modulated signal
    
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
    
    % Time vector for passband signal
    t = (0:N-1) / fs;  % Time vector based on sampling frequency
    
    % Passband modulation (I*cos(2*pi*fc*t) - Q*sin(2*pi*fc*t))
    signal_passband = real(signal_IQ) .* cos(2 * pi * fc * t)' - imag(signal_IQ) .* sin(2 * pi * fc * t)';
    
    % Plot I/Q baseband constellation
    figure;
    scatter(real(signal_IQ), imag(signal_IQ), 'filled');
    title([num2str(M) '-QAM Constellation']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    grid on;
    axis square;
    
    % Plot the passband waveform
    figure;
    plot(t, signal_passband);
    title(['Passband Waveform for ', num2str(M), '-QAM']);
    xlabel('Time (s)');
    ylabel('Amplitude');
end
