% Function: runCompoundNetworkSim()
% Parameters
%  K - the number of packets in the application message
%  p - the probability of failure per individual link
%  N - the number of simulations to run
%
% Returns: average number of transmissions across all simulations
function result = runCompoundNetworkSim(K, p, N)

    simResults = ones(1, N);

    for i = 1:N
        txAttemptCount = 0;
        pktSuccessCount = 0;

        while pktSuccessCount < K

            success = false;

            while success == false
                
                txAttemptCount = txAttemptCount + 1;

                r1 = rand;
                r2 = rand;

                while r1 < p && r2 < p

                    r1 = rand;
                    r2 = rand;

                    txAttemptCount = txAttemptCount + 1;
                end

                r = rand;
                if r >= p
                    success = true;
                end
            end
            pktSuccessCount = pktSuccessCount + 1;
        end

        simResults(i) = txAttemptCount;
    end

    result = mean(simResults);
end
