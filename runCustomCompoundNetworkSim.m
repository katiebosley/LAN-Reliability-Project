% Task 5 – Custom Compound Network Simulation

function result = runCustomCompoundNetworkSim(K, p1, p2, p3, N)

    simResults = ones(1, N);

    for i = 1:N
        txAttemptCount = 0;
        pktSuccessCount = 0;

        while pktSuccessCount < K
            txAttemptCount = txAttemptCount + 1;

            % path 1: two series links
            r1 = rand;
            r2 = rand;
            path1_success = (r1 > p1) && (r2 > p2);

            % path 2: signle link
            r3 = rand;
            path2_success = (r3 > p3);

            % success if either path succeeds
            if path1_success || path2_success
                pktSuccessCount = pktSuccessCount + 1;
            end
        end

        simResults(i) = txAttemptCount;
    end

    result = mean(simResults);
end
