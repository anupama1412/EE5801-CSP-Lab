function [signal_passband, signal_IQ] = PAM_modulation(M, N, fc, fs)
    % M: Modulation order (2 for 2-PAM, 4 for 4-PAM, etc.)
    % N: Number of symbols to transmit
    % fc: Carrier frequency (for passband signal)
    % fs: Sampling frequency
    % Generates PAM modulated signal
    
    % Generate random data symbols
    data_symbols = randi([0 M-1], 1, N);
    
    % Generate PAM baseband symbols (using Gray coding)
    pam_symbols = 2*data_symbols - (M-1);
    
    % Time vector for one symbol period
    t_symbol = (0:N-1) / fs;
    
    % Generate passband signal
    signal_passband = pam_symbols .* cos(2 * pi * fc * t_symbol);
    
    % Baseband signal (I and Q)
    signal_IQ.I = pam_symbols;
    signal_IQ.Q = zeros(size(pam_symbols));  % PAM has no imaginary part in baseband
    
    % Plot the signal space representation
    figure;
    scatter(signal_IQ.I, signal_IQ.Q);
    title(['Signal Space Representation for ', num2str(M), '-PAM']);
    xlabel('In-phase (I)');
    ylabel('Quadrature (Q)');
    
    % Plot the passband waveform
    figure;
    plot(t_symbol, signal_passband);
    title(['Passband Waveform for ', num2str(M), '-PAM']);
    xlabel('Time (s)');
    ylabel('Amplitude');
end
