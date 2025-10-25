%% Function runTwoParallelLinkSim()
% Parameters
%  K - the number of packets in the application message
%  p - the probability of failure per individual link
%  N - the number of simulations to run
%
% Returns: the average number of transmissions across N simulations

function result = runTwoParallelLinkSim(K, p, N)

    simResults = ones(1, N); % store results

    for i = 1:N
        txAttemptCount = 0; % transmission count
        pktSuccessCount = 0; % number of packets that have made it across

        while pktSuccessCount < K
            txAttemptCount = txAttemptCount + 1;

            % each packet goes across two links
            r1 = rand; 
            r2 = rand;

            % success if either link succeeds (r > p)
            if (r1 > p) || (r2 > p)
                pktSuccessCount = pktSuccessCount + 1;
            end
        end

        simResults(i) = txAttemptCount; % record total attempts
    end

    result = mean(simResults);
end
