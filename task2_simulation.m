%% Task 2 - Two Series Link Network Simulation
% simulates the number of transmissions required to successfully transmit
% an application message consisting of K packets across the network
% shown in the figure below where all links have the same probability, p, 
% of unsuccessfully transmitting an individual packet.

K_values = [1, 5, 15, 50, 100];
N = 1000;
p_values = 0:0.01:0.99;
colors = lines(5); % different colors for each K

% Individual plots
for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    simAverage = zeros(size(p_values));
    calcAverage = zeros(size(p_values));

    for i = 1:length(p_values)
        p = p_values(i);
        simAverage(i) = runTwoSeriesLinkSim(K, p, N);
        calcAverage(i) = K / ((1 - p)^2); % expected value now that there are two links to go through
    end

    figure;
    semilogy(p_values, calcAverage, '-', 'Color', colors(kIndex,:), 'LineWidth', 1); 
    hold on;
    semilogy(p_values, simAverage, 'o', 'Color', colors(kIndex,:), ...
        'MarkerSize', 5, 'MarkerFaceColor', 'none', 'LineWidth', 1);
    grid on;
    xlabel('Failure Probability');
    ylabel('Average Transmissions');
    title('Two Series Link Network', K);
end

% Combined plot
figure;
for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    calcAverage = K ./ ((1 - p_values).^2);
    semilogy(p_values, calcAverage, '-', 'Color', colors(kIndex,:), 'LineWidth', 1); hold on;
end
for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    simAverage = arrayfun(@(p) runTwoSeriesLinkSim(K, p, N), p_values);
    semilogy(p_values, simAverage, 'o', 'Color', colors(kIndex,:), ...
        'MarkerSize', 5, 'MarkerFaceColor', 'none', 'LineWidth', 1);
end
grid on;
xlabel('Failure Probability');
ylabel('Average Transmissions');
title('Two Series Link Network – All K Values');
