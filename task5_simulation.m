% Task 5 – Compound Network with Different Probabilities
% Modifies the runCustomCompoundNetworkSim() function to now allow for different packet failure
% probabilities on a per link basis.

K_values = [1 5 10];
N = 1000;
p_range = 0.01:0.01:0.99;

% Each row corresponds to one of the six figures in the table:
% [p1 p2 varyingLink]
scenarios = {
    [0.10 0.60 3];   % Fig 1: p1=10%, p2=60%, vary p3
    [0.60 0.10 3];   % Fig 2: p1=60%, p2=10%, vary p3
    [0.10 NaN 2];    % Fig 3: p1=10%, vary p2, p3=60%
    [0.60 NaN 2];    % Fig 4: p1=60%, vary p2, p3=10%
    [NaN 0.10 1];    % Fig 5: vary p1, p2=10%, p3=60%
    [NaN 0.60 1];    % Fig 6: vary p1, p2=60%, p3=10%
};

for s = 1:length(scenarios)
    sc = scenarios{s};
    p1_fixed = sc(1);
    p2_fixed = sc(2);
    varying = sc(3);

    figure;
    hold on;
    set(gca, 'YScale', 'log');
    grid on;

    for k = 1:length(K_values)
        K = K_values(k);
        avgResults = zeros(size(p_range));

        for j = 1:length(p_range)
            p_var = p_range(j);

            switch varying
                case 1
                    p1 = p_var; p2 = p2_fixed; p3 = 0.60;  % for figs 5,6
                case 2
                    p1 = p1_fixed; p2 = p_var; p3 = (s==3)*0.60 + (s==4)*0.10; % figs 3,4
                case 3
                    p1 = p1_fixed; p2 = p2_fixed; p3 = p_var; % figs 1,2
            end

            avgResults(j) = runCustomCompoundNetworkSim(K, p1, p2, p3, N);
        end

        semilogy(p_range, avgResults, 'o', 'DisplayName', sprintf('K=%d', K));
    end

    xlabel('Failure Probability');
    ylabel('Average Transmissions');
    title('Task 5 Scenario');
end
