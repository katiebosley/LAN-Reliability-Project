% Task 1 - Single Link Network Simulation
% Simulate the average number of transmissions required to transmit an 
% application message made up of K packets through a single link network

K_values = [1, 5, 15, 50, 100];
N = 1000;
p_values = 0:0.01:0.99;
colors = lines(5); % different colors for each K

% Loop through each K
for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    simAverage = zeros(size(p_values)); % creates an array for the simulated results
    calcAverage = zeros(size(p_values)); % creates an array for the calculated results

    for i = 1:length(p_values) % failure probabilities
        p = p_values(i);
        simAverage(i) = runSingleLinkSim(K, p, N); % calls function to get average # of trasnmissions
        calcAverage(i) = K / (1 - p); % expected average
    end

    % create figures for each K
    figure;
    semilogy(p_values, calcAverage, '-', 'Color', colors(kIndex,:), 'LineWidth', 1); % semilogy makes it logarithmic on the y axis
    hold on; 
    semilogy(p_values, simAverage, 'o', 'Color', colors(kIndex,:), ...
             'MarkerSize', 5, 'MarkerFaceColor', 'none', 'LineWidth', 1);
    grid on;
    xlabel('Failure Probability'); % defines the labels of the graph
    ylabel('Average Transmissions');
    title('Single Link Network', K);
end

% combined plot
figure;
for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    p_values = 0:0.01:0.99;
    calcAverage = K ./ (1 - p_values);
    semilogy(p_values, calcAverage, '-', 'Color', colors(kIndex,:), 'LineWidth', 1.5); hold on;
end

for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    p_values = 0:0.01:0.99;
    simAverage = arrayfun(@(p) runSingleLinkSim(K, p, N), p_values);
    semilogy(p_values, simAverage, 'o', 'Color', colors(kIndex,:), ...
             'MarkerSize', 5, 'MarkerFaceColor', 'none', 'LineWidth', 1);
end

grid on;
xlabel('Failure Probability');
ylabel('Average Transmissions');
title('Single Link Network – All K Values');


