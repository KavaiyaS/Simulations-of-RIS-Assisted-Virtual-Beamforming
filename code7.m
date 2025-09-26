% Number of simulation runs
numRuns = 1000;

% Vehicle speeds (in meters per second)
vehicleSpeeds = [10, 20, 30]; % Specify the desired vehicle speeds

% Distance between eavesdropper and car (in meters)
distance = 30; % Specify the desired distance

% Number of eavesdropper positions
numPositions = 100;

% Secrecy rate for each vehicle speed and eavesdropper position
secrecyRate = zeros(numPositions, numel(vehicleSpeeds));

% Perform Monte Carlo simulation for each vehicle speed and eavesdropper position
for s = 1:numel(vehicleSpeeds)
    for p = 1:numPositions
        successfulTransmissions = 0;

        for i = 1:numRuns
            % Generate random eavesdropper position within the given distance
            eavesdropperPosition = distance * rand;

            % Compute the transmission time based on the vehicle speed and distance
            transmissionTime = distance / vehicleSpeeds(s);

            % Check if the transmission is successful (i.e., eavesdropper is outside the transmission range)
            if eavesdropperPosition > distance
                successfulTransmissions = successfulTransmissions + 1;
            end
        end

        % Compute the secrecy rate as the ratio of successful transmissions to total runs
        secrecyRate(p, s) = successfulTransmissions / numRuns;
    end
end

% Plot eavesdropper positions versus secrecy rate for various vehicle speeds
figure;
hold on;
for s = 1:numel(vehicleSpeeds)
  semilogy(1:numPositions, secrecyRate(:, s), 'LineWidth', 1.5);
end
hold off;
xlabel('Eavesdropper Position');
ylabel('Secrecy Rate');
title('Eavesdropper Positions vs. Secrecy Rate');
grid on;

% Add a legend for vehicle speeds
legend('10 m/s', '20 m/s', '30 m/s', 'Location', 'southeast');
