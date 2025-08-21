function MonteCarlo_simulation_AWGN()
    % Parameters
    M = 16;                % Modulation order for 16-PAM, 16-PSK, and 16-QAM
    numSymbols = 1e6;      % Number of symbols for each SNR
    SNR_dB = 0:2:50;       % SNR range in dB
    target_BER = 1e-5;     % Target BER
    k = log2(M);           % Bits per symbol
    
    % Initialize BER and SER arrays
    BER_PAM = zeros(1, length(SNR_dB));
    SER_PAM = zeros(1, length(SNR_dB));
    BER_PSK = zeros(1, length(SNR_dB));
    SER_PSK = zeros(1, length(SNR_dB));
    BER_QAM = zeros(1, length(SNR_dB));
    SER_QAM = zeros(1, length(SNR_dB));
    
    % Monte Carlo Simulation
    for i = 1:length(SNR_dB)
        snr = 10^(SNR_dB(i)/10);  % Linear SNR
        
        % 16-PAM Modulation
        [BER_PAM(i), SER_PAM(i)] = simulate_PAM(M, numSymbols, snr, k);
        
        % 16-PSK Modulation
        [BER_PSK(i), SER_PSK(i)] = simulate_PSK(M, numSymbols, snr, k);
        
        % 16-QAM Modulation
        [BER_QAM(i), SER_QAM(i)] = simulate_QAM(M, numSymbols, snr, k);
        
        % Stop if target BER reached
        if BER_PAM(i) < target_BER && BER_PSK(i) < target_BER && BER_QAM(i) < target_BER
            break;
        end
    end
    
    % Plot BER
    figure;
    semilogy(SNR_dB, BER_PAM, 'b-o', SNR_dB, BER_PSK, 'r-*', SNR_dB, BER_QAM, 'g-s');
    grid on;
    title('BER vs SNR for 16-PAM, 16-PSK, and 16-QAM over AWGN');
    xlabel('SNR (dB)');
    ylabel('Bit Error Rate (BER)');
    legend('16-PAM', '16-PSK', '16-QAM');
    
    % Plot SER
    figure;
    semilogy(SNR_dB, SER_PAM, 'b-o', SNR_dB, SER_PSK, 'r-*', SNR_dB, SER_QAM, 'g-s');
    grid on;
    title('SER vs SNR for 16-PAM, 16-PSK, and 16-QAM over AWGN');
    xlabel('SNR (dB)');
    ylabel('Symbol Error Rate (SER)');
    legend('16-PAM', '16-PSK', '16-QAM');
end

function [BER, SER] = simulate_PAM(M, numSymbols, snr, k)
    % Generate random symbols
    data_symbols = randi([0 M-1], 1, numSymbols);
    % Modulate using 16-PAM
    pam_symbols = 2*data_symbols - (M-1);
    % Add AWGN noise
    noise_power = (M^2 - 1) / (3 * snr);
    received_symbols = pam_symbols + sqrt(noise_power) * randn(size(pam_symbols));
    % Demodulate and calculate errors
    demod_symbols = round((received_symbols + (M-1)) / 2);
    demod_symbols = min(max(demod_symbols, 0), M-1);
    SER = mean(demod_symbols ~= data_symbols);
    BER = SER / k;  % PAM error calculation is simpler due to the direct mapping
end

function [BER, SER] = simulate_PSK(M, numSymbols, snr, k)
    % Generate random symbols
    data_symbols = randi([0 M-1], 1, numSymbols);
    % Modulate using 16-PSK
    phase_angles = 2 * pi * data_symbols / M;
    psk_symbols = exp(1j * phase_angles);
    % Add AWGN noise
    noise_power = 1 / snr;
    noise = sqrt(noise_power / 2) * (randn(size(psk_symbols)) + 1j * randn(size(psk_symbols)));
    received_symbols = psk_symbols + noise;
    % Demodulate and calculate errors
    demod_symbols = mod(round(angle(received_symbols) * M / (2 * pi)), M);
    SER = mean(demod_symbols ~= data_symbols);
    BER = SER / k;
end

function [BER, SER] = simulate_QAM(M, numSymbols, snr, k)
    % Generate random symbols
    data_symbols = randi([0 M-1], 1, numSymbols);
    % Map symbols to 16-QAM constellation points
    I_values = -(sqrt(M)-1):2:(sqrt(M)-1);
    Q_values = -(sqrt(M)-1):2:(sqrt(M)-1);
    [I_grid, Q_grid] = meshgrid(I_values, Q_values);
    constellation = I_grid(:) + 1j * Q_grid(:);
    constellation = constellation / sqrt(mean(abs(constellation).^2));
    % Modulate using 16-QAM
    qam_symbols = constellation(data_symbols + 1);
    % Add AWGN noise
    noise_power = 1 / snr;
    noise = sqrt(noise_power / 2) * (randn(size(qam_symbols)) + 1j * randn(size(qam_symbols)));
    received_symbols = qam_symbols + noise;
    % Demodulate and calculate errors
    distances = abs(received_symbols - constellation.');
    [~, demod_symbols] = min(distances, [], 2);
    demod_symbols = demod_symbols.' - 1;
    SER = mean(demod_symbols ~= data_symbols);
    BER = SER / k;
end
