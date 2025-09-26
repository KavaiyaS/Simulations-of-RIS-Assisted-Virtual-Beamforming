% Number of cars
N = 10;
H = randn(10, 4) + 1j * randn(10, 4);  % Channel matrix
d = [100, 200, 150, 120, 180, 130, 140, 160, 170, 190];  % Distance vector
i = 3;  % Car index
q = 0.5;  % Quality of service requirements
P_total = 10;
% Transmit power allocation for each car
transmit_power = zeros(1, N);

% Loop through each car index
for i = 1:N
    % Calculate transmit power allocation based on the algorithm
    transmit_power(i) = TransmitPowerAllocationOptimization(H, d, i, q, P_total);
end


% Plotting Transmit Power Allocation vs Car Index
figure;
plot(1:N, transmit_power, 'o-', 'LineWidth', 2);
xlabel('Car Index');
ylabel('Transmit Power Allocation');
title('Transmit Power Allocation vs Car Index');
grid on;
