% Number of cars
numCars = [10, 20, 30]; % Specify the desired number of cars

% Fading conditions for each car
numFading = numel(numCars);
fading = cell(numFading, 1);

% Generate fading conditions for each car
for i = 1:numFading
    fading{i} = rand(numCars(i), 1); % Random fading values between 0 and 1 for each car
end

% Transmit power allocation for each car
powerAllocation = cell(numFading, 1);

% Allocate higher power to cars with poor fading conditions
for i = 1:numFading
    powerAllocation{i} = zeros(numCars(i), 1);
    
    for j = 1:numCars(i)
        if fading{i}(j) < 0.3 % Threshold for poor fading conditions
            powerAllocation{i}(j) = 10; % High power allocation for poor fading cars
        else
            powerAllocation{i}(j) = 1; % Normal power allocation for other cars
        end
    end
end

% Plot comparative line charts for transmit power allocation
figure;
hold on;

markers = {'o', 's', 'd'}; % Marker types for each line plot
colors = {'b', 'g', 'r'}; % Line colors for each line plot

for i = 1:numFading
    plot(1:numCars(i), powerAllocation{i}, 'Marker', markers{i}, 'Color', colors{i}, 'LineWidth', 2);
end

hold off;
xlabel('Car Index');
ylabel('Transmit Power Allocation');
title('Transmit Power Allocation vs Car Index');
legendCell = cellstr(num2str(numCars', '%d Cars'));
legend(legendCell, 'Location', 'northwest');

% Add technical details into the graph
text(numCars(1)+0.1, powerAllocation{1}(1)+0.2, 'Poor Fading', 'Color', 'r');
text(numCars(1)+0.1, powerAllocation{1}(1)-0.2, 'High Power Allocation', 'Color', 'r');
text(numCars(end)-2.5, powerAllocation{end}(end)-0.2, 'Normal Fading', 'Color', 'b');
text(numCars(end)-2.5, powerAllocation{end}(end)+0.2, 'Normal Power Allocation', 'Color', 'b');
