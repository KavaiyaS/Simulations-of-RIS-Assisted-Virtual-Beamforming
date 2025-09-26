% Number of simulation runs
numRuns = 1000;

% Reflection coefficients for RIS elements
reflectionCoefficients = [0.1, 0.3, 0.5, 0.7, 0.9]; % Specify the desired reflection coefficients

% Number of cars
numCars = [5, 10, 15, 20, 25]; % Specify the desired number of cars

% Signal power and interference power
signalPower = 1;
interferencePower = 0.5;

% QKD Improvement Factor (hypothetical gain factor due to QKD security)
QKD_Gain = 1.2; 

% SINR for each reflection coefficient and number of cars (without and with QKD)
SINR_without_QKD = zeros(numRuns, numel(reflectionCoefficients), numel(numCars));
SINR_with_QKD = zeros(numRuns, numel(reflectionCoefficients), numel(numCars));

% Perform Monte Carlo simulation for each reflection coefficient and number of cars
for r = 1:numel(reflectionCoefficients)
    for c = 1:numel(numCars)
        for i = 1:numRuns
            % Generate random fading gains
            fadingGain = randn(numCars(c), 1) + 1i * randn(numCars(c), 1);
            
            % Compute received signal power and interference power (without QKD)
            receivedSignalPower = abs(reflectionCoefficients(r) * fadingGain).^2 * signalPower;
            receivedInterferencePower = interferencePower;
            
            % Compute SINR without QKD
            SINR_without_QKD(i, r, c) = mean(receivedSignalPower) / (mean(receivedInterferencePower) + interferencePower);
            
            % Compute SINR with QKD (assuming QKD enhances security and improves effective SINR)
            SINR_with_QKD(i, r, c) = QKD_Gain * SINR_without_QKD(i, r, c);
        end
    end
end

% Plot comparative results for SINR
figure;
hold on;

% Define line styles and markers for each number of cars
lineStyles = {'-', '--', ':', '-.', '-'};
markers = {'o', 's', 'd', 'v', '^'};
colors = lines(numel(numCars));

legends = {};

% Plot SINR without QKD
for c = 1:numel(numCars)
    semilogy(reflectionCoefficients, mean(SINR_without_QKD(:, :, c)), lineStyles{c}, 'Color', colors(c, :), 'LineWidth', 1.5, 'Marker', markers{c}, 'MarkerSize', 8);
    legends{end+1} = sprintf('Without QKD - Cars = %d', numCars(c));
end

% Plot SINR with QKD
for c = 1:numel(numCars)
    semilogy(reflectionCoefficients, mean(SINR_with_QKD(:, :, c)), strcat(lineStyles{c}, '--'), 'Color', colors(c, :), 'LineWidth', 1.5, 'Marker', markers{c}, 'MarkerSize', 8);
    legends{end+1} = sprintf('With QKD - Cars = %d', numCars(c));
end

hold off;
xlabel('Reflection Coefficient');
ylabel('SINR (dB)');
title('SINR vs Reflection Coefficient (With and Without QKD)');
xticks(reflectionCoefficients);
grid on;

legend(legends, 'Location', 'northwest');
