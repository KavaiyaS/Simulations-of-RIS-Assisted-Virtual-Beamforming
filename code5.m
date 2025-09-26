% Number of simulation runs
numRuns = 1000;

% Number of cars
numCars = [5, 10, 15, 20, 25]; % Specify the desired number of cars

% Transmission time (in seconds)
transmissionTime = 10;

% 6G channel parameters
channelParam = [1, 2, 3]; % Specify different channel parameters

% Throughput for each number of cars and channel parameter
throughput = zeros(numel(numCars), numel(channelParam));

% Perform Monte Carlo simulation for each number of cars and channel parameter
for c = 1:numel(numCars)
    for p = 1:numel(channelParam)
        totalPackets = 0;

        for i = 1:numRuns
            % Generate random packet arrivals for each car
            packetArrivals = poissrnd(1, numCars(c), 1);

            % Apply channel-specific modifications to packet arrivals
            % Based on the channel parameter
            if channelParam(p) == 1
                % Channel parameter 1 modifications
                packetArrivals = 1.2 * packetArrivals; % Increase packet arrivals by 20%
            elseif channelParam(p) == 2
                % Channel parameter 2 modifications
                packetArrivals = 0.8 * packetArrivals; % Reduce packet arrivals by 20%
            elseif channelParam(p) == 3
                % Channel parameter 3 modifications
                % No modifications required
            end

            % Compute total packets transmitted
            totalPackets = totalPackets + sum(packetArrivals);
        end

        % Compute average throughput
        throughput(c, p) = totalPackets / (numRuns * transmissionTime);
    end
end

% Plot time versus throughput with channel parameter comparison
figure;
hold on;
for p = 1:numel(channelParam)
    plot(numCars, throughput(:, p), 'o-', 'LineWidth', 1.5, 'MarkerSize', 8);
end
hold off;
xlabel('Number of Cars');
ylabel('Throughput (packets/second)');
title('Time versus Throughput');
grid on;

% Add a legend for channel parameters
legend('Channel Param 1', 'Channel Param 2', 'Channel Param 3', 'Location', 'northwest');
