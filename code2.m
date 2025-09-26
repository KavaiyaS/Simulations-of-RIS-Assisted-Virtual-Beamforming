% Number of simulation runs
numRuns = 1000;

% Reflection coefficients for RIS elements
reflectionCoefficients = [0.1, 0.3, 0.5, 0.7, 0.9]; % Specify the desired reflection coefficients

% Number of cars
numCars = [5, 10, 15, 20, 25]; % Specify the desired number of cars

% Signal power and interference power
signalPower = 1;
interferencePower = 0.5;

% SINR for each reflection coefficient and number of cars
SINR = zeros(numRuns, numel(reflectionCoefficients), numel(numCars));

% Perform Monte Carlo simulation for each reflection coefficient and number of cars
for r = 1:numel(reflectionCoefficients)
    for c = 1:numel(numCars)
        for i = 1:numRuns
            % Generate random fading gains
            fadingGain = randn(numCars(c), 1) + 1i * randn(numCars(c), 1);
            
            % Compute received signal power and interference power
            receivedSignalPower = abs(reflectionCoefficients(r) * fadingGain).^2 * signalPower;
            receivedInterferencePower = interferencePower;
            
            % Compute SINR
            SINR(i, r, c) = mean(receivedSignalPower) / (mean(receivedInterferencePower) + interferencePower);
        end
    end
end

% Plot comparative results for SINR
figure;
hold on;

% Define line styles and markers for each number of cars
lineStyles = {'-', '--', ':', '-.', '-'}; % Modify line styles as desired
markers = {'o', 's', 'd', 'v', '^'}; % Modify markers as desired

for c = 1:numel(numCars)
  semilogy(reflectionCoefficients, mean(SINR(:, :, c)), lineStyles{c}, 'LineWidth', 1.5, 'Marker', markers{c}, 'MarkerSize', 8);
end

hold off;
xlabel('Reflection Coefficient');
ylabel('SINR (dB)');
title('SINR vs Reflection Coefficient');
xticks(reflectionCoefficients);
grid on;

% Add legends
legends = cell(1, numel(numCars));
for c = 1:numel(numCars)
    legends{c} = sprintf('Number of Cars = %d', numCars(c));
end
legend(legends, 'Location', 'northwest');
