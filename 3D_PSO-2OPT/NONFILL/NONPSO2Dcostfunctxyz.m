function [torque,cords,cost] =  NONPSO2Dcostfunctxyz(T,iter,startcord,endcord,xyrlim)
%% Finds the path between two points, and the torque usage

c3 = 0.00005;

poppgroup = size(T,1);
groups = size(T,2);

localgencost = zeros(poppgroup,groups);

for i = 1:groups
    for j = 1:poppgroup
        [localgencost(j,i),~,~] = NONcostfunctxyz(startcord,endcord,T{j,i},xyrlim);
    end
end

localbestcost = localgencost;
localbest = T;
localgen = localbest;
localgenhold = localbest;

[globalbestcost,globin] = min(localgencost);
globalbest = cell(1,groups);
for k = 1:groups
    globalbest{1,k} = localbest{globin(k),k};
end

count = 0;

while (count < iter)

    if count / iter < 0.5

        c1 = 0.25*(4*((count/iter)-0.5)^2 +3/2);
        c2 = 0.0025*(-4*((count/iter)-0.5)^2 +3/2);
        w = 1.25;
    elseif count / iter >= 0.5

        c1 = 0.25*(-4*((count/iter)-0.5)^2 +3/2);
        c2 = 0.025*(4*((count/iter)-0.5)^2 +3/2);
        w =  1;
    end
    % 
    % c1 = 2.5;
    %     c2 = 0.05;
    %     w = 1;

    r1 = rand(length(T{1,1}),3);
    r2 = rand(length(T{1,1}),3);
    r3 = rand(length(T{1,1}),3);


    for ii = 1:groups
        for jj = 1:poppgroup


            localgencur = (localgen{jj,ii});
            localbestcur = (globalbest{1,ii});
            globalbestcur = (globalbest{1,ii});


            localgenhold{jj,ii} = 1*(w.*localgencur(:,1:3) + ...
                (c1.*r1.*(localbestcur(:,1:3) - localgencur(:,1:3))) + ...
                (c2.*r2.*(globalbestcur(:,1:3) - localgencur(:,1:3))));

            unnorm = (localgenhold{jj,ii} + ...
                c3.*r3.*((localbestcur(:,1:3) - globalbestcur(:,1:3))/2 - localgenhold{jj,ii}));

            % unnorm(unnorm(:,1)>1,1) = 1; unnorm(unnorm(:,1)<-1,1) = -1;
            % unnorm(unnorm(:,2)>1,2) = 1; unnorm(unnorm(:,2)<-1,2) = -1;

            localgen{jj,ii} = unnorm;

        end
    end

    for i = 1:groups
        for j = 1:poppgroup
            [localgencost(j,i),~,~] = NONcostfunctxyz(startcord,endcord,localgen{j,i},xyrlim);
        end
    end
    
    genin = find(localgencost < localbestcost);

    if ~isempty(genin)
        for jj = 1:length(genin)
            localbest{genin(jj)} = localgen{genin(jj)};
            localbestcost(jj) = localgencost(jj);
        end
    end

    [minloc,locin]=min(localbestcost);
    for iii = 1:length(minloc)
        if minloc(1,iii) < globalbestcost(1,iii)
            globalbestcost(1,iii) = minloc(1,iii);
            globalbest{1,iii} = localbest{locin(1,iii),iii};
        end
    end
    

    count = count + 1;
end

[~,inddd]= min(globalbestcost);

[cost,cords,torque] = NONcostfunctxyz(startcord,endcord,globalbest{1,inddd},xyrlim);
end 