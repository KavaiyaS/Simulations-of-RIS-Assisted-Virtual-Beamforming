% Virtual Beam Selection Algorithm

% Parameters
numBeams = 8;                   % Number of virtual beams
SNRthreshold = 10;              % SNR threshold for beam selection
SNRdB = zeros(1, numBeams);     % SNR values for each beam

% Simulated SNR values (replace with your own data)
SNRdB(1) = 20;                  % SNR value for Beam 1
SNRdB(2) = 18;                  % SNR value for Beam 2
SNRdB(3) = 16;                  % SNR value for Beam 3
SNRdB(4) = 14;                  % SNR value for Beam 4
SNRdB(5) = 12;                  % SNR value for Beam 5
SNRdB(6) = 10;                  % SNR value for Beam 6
SNRdB(7) = 8;                   % SNR value for Beam 7
SNRdB(8) = 6;                   % SNR value for Beam 8

% Select beams based on SNR threshold
selectedBeams = find(SNRdB >= SNRthreshold);

% Plotting
figure;
stem(1:numBeams, SNRdB, 'filled', 'MarkerSize', 8);
hold on;
stem(selectedBeams, SNRdB(selectedBeams), 'r', 'filled', 'MarkerSize', 8);
hold off;
xlabel('Beam Index');
ylabel('SNR (dB)');
title('Virtual Beam Selection');
legend('All Beams', 'Selected Beams');
grid on;
