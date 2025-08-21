function [signal_passband, signal_IQ] = PSK_modulation(M, N, fc, fs)
    % M: Modulation order (4 for QPSK, 8 for 8-PSK, 16 for 16-PSK, etc.)
    % N: Number of symbols to transmit
    % fc: Carrier frequency (for passband signal)
    % fs: Sampling frequency
    % Generates PSK modulated signal
    
    % Generate random data symbols
    data_symbols = randi([0 M-1], 1, N);
    
    % PSK phase angles
    phase_angles = 2 * pi * data_symbols / M;
    
    % Time vector for one symbol period
    t = (0:N-1) / fs;
    
    % Generate baseband I and Q components
    signal_IQ.I = cos(phase_angles);
    signal_IQ.Q = sin(phase_angles);
    
    % Generate passband signal
    signal_passband = signal_IQ.I .* cos(2 * pi * fc * t) - signal_IQ.Q .* sin(2 * pi * fc * t);
    
    % Plot the signal space representation (constellation diagram)
    figure;
    scatter(signal_IQ.I, signal_IQ.Q);
    title(['Signal Space Representation for ', num2str(M), '-PSK']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    xlim([-1.5, 1.5]);
    ylim([-1.5, 1.5]);
    
    % Plot the passband waveform
    figure;
    plot(t, signal_passband);
    title(['Passband Waveform for ', num2str(M), '-PSK']);
    xlabel('Time (s)');
    ylabel('Amplitude');
end
