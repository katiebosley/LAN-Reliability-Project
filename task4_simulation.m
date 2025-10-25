%% Task 4 – Compound Network Simulation
% simulates the number of transmissions required to successfully transmit
% an application message consisting of K packets across the network shown
% in the figure below where all links have the same probability, p, 
% of unsuccessfully transmitting an individual packet.

K_values = [1 5 15 50 100];
N = 1000;
p_values = 0:0.01:0.99;
colors = lines(5); % different colors for each K

for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    simAverage = zeros(size(p_values));

    for i = 1:length(p_values)
        p = p_values(i);
        simAverage(i) = runCompoundNetworkSim(K, p, N);
    end

    % Plot individual figure for each K
    figure;
    semilogy(p_values, simAverage, 'o', 'Color', colors(kIndex,:), ...
        'MarkerSize', 5, 'MarkerFaceColor', 'none', 'LineWidth', 1);
    xlabel('Failure Probability');
    ylabel('Average Transmissions');
    title('Compound Network', K);
    grid on;

end

figure;
hold on; grid on; set(gca,'YScale','log');

for kIndex = 1:length(K_values)
    K = K_values(kIndex);
    simAverage = zeros(size(p_values));

    for i = 1:length(p_values)
        p = p_values(i);
        simAverage(i) = runCompoundNetworkSim(K, p, N);
    end

    semilogy(p_values, simAverage, 'o', 'Color', colors(kIndex,:), ...
        'MarkerSize', 5, 'MarkerFaceColor', 'none', 'LineWidth', 1, ...
        'DisplayName', sprintf('K = %d', K));
end

xlabel('Failure Probability');
ylabel('Average Transmissions');
title('Compound Network: All K Values');
grid on;

