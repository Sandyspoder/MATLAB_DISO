function [energy,cords,cost,outputbest] =  PSO2Dcostfunctxyz(T,iter,startcord,endcord,xyrlim)
%% Finds the path between two points, and the energy usage
outputbest = zeros(1,iter);

% Mutation strat coeffecient
c3 = 1/25;


poppgroup = size(T,1);
% This checks to see if this is a local or global PSO
groups = size(T,2);

% Initialiasing the cost variable storage  
localgencost = zeros(poppgroup,groups);

% Finding the cost value for each particle
for i = 1:groups
    for j = 1:poppgroup
        [localgencost(j,i),~,~] = costfunctxyz(startcord,endcord,T{j,i},xyrlim);
    end
end

% Intialising First iteration to be the localbest costs
localbestcost = localgencost;
localbest = T;
localgen = localbest;
localgenhold = localbest;

% Finding global best from the first iteration
[globalbestcost,globin] = min(localgencost);
globalbest = cell(1,groups);
for k = 1:groups
    globalbest{1,k} = localbest{globin(k),k};
end

% Intialising the Break condition
count = 0;

while (count < iter)

    % Defining the dynamic acceleration coeffcients
    if count / iter < 0.5

        c1 = (1)*(4*((count/iter)-0.5)^2 +3/2);
        c2 = (1)*(-4*((count/iter)-0.5)^2 +3/2);
        w = 1;
    elseif count / iter >= 0.5

        c1 = (1)*(-4*((count/iter)-0.5)^2 +3/2);
        c2 = (1)*(4*((count/iter)-0.5)^2 +3/2);
        w = 1;
    end
    
    % add random scaling to the acceleration co-effcients
    r1 = rand(length(T{1,1}),3);
    r2 = rand(length(T{1,1}),3);
    r3 = rand(length(T{1,1}),3);

    
    % iterates through all particles and performs the PSO operation
    for ii = 1:groups
        for jj = 1:poppgroup


            localgencur = (localgen{jj,ii});
            localbestcur = (localbest{jj,ii});
            globalbestcur = (globalbest{1,ii});


            localgenhold{jj,ii} = 1*(w.*localgencur(:,1:3) + ...
                (c1.*r1.*(localbestcur(:,1:3) - localgencur(:,1:3))) + ...
                (c2.*r2.*(globalbestcur(:,1:3) - localgencur(:,1:3))));

            unnorm = (localgenhold{jj,ii} + ...
                c3.*r3.*((localbestcur(:,1:3) - globalbestcur(:,1:3))/2 - localgenhold{jj,ii}));

            localgen{jj,ii} = unnorm;

        end
    end
    
    % Find the new values of the current particles
    for i = 1:groups
        for j = 1:poppgroup
            [localgencost(j,i),~,~] = costfunctxyz(startcord,endcord,localgen{j,i},xyrlim);
        end
    end
    
    % Find if there has been any new localbestcosts
    genin = find(localgencost < localbestcost);
    
    % Update the new localbestcosts
    if ~isempty(genin)
        for jj = 1:length(genin)
            localbest{genin(jj)} = localgen{genin(jj)};
            localbestcost(genin(jj)) = localgencost(genin(jj));
        end
    end

    % Finding the globalbestcost 
    [minloc,locin]=min(localbestcost);
    for iii = 1:length(minloc)
        if minloc(1,iii) < globalbestcost(1,iii)
            globalbestcost(1,iii) = minloc(1,iii);
            globalbest{1,iii} = localbest{locin(1,iii),iii};
        end
    end
    
    % Incrementing the iteration counter 
    count = count + 1;
    % Varible to prove convergence
    outputbest(count) = minloc;
end

% Finding the globalbestcost
[~,inddd]= min(globalbestcost);
% Finding the output coordinates and energy from the pointmass
[cost,cords,energy] = costfunctxyz(startcord,endcord,globalbest{1,inddd},xyrlim);
end 