function [newene,outcords,mastind,curbestene] = Two_OPT_BGA_3D(N,cords,popsize,iter,xyrlim)
%% Perform 2-OPT algorithm on a cordinate system, only in the x,y domain
% will accept the a 3D cordinate system,
% N = number of vector points
% cords = array of random 2D vector points

mastind = (1:N);

% setting the iteration counter
opit = 1 ;

% current best value is the current best tour cost
curbestene = zeros(N*500,1);

% Setting the for loop end condition 
n = N -1;

transcordcell = cell(N,N);
transenemat = zeros(N,N);
transcostmat = zeros(N,N);
% checking so see if the itteration counter exceeds 50000

% first run with default orientation, aka the index of the master list
for k = 1:n
    [tempene,linkcord,MILPcost] = bin_genet_algo_3D(cords(mastind(k),:),cords(mastind(k+1),:),popsize,iter,xyrlim);
    breacc = 0;
    while (MILPcost > 0) & (breacc < 10)
        [temptempene,templinkcord,MILPcost] = bin_genet_algo_3D(linkcord(end,:),cords(mastind(k+1),:),popsize,iter,xyrlim);
        tempene = tempene + temptempene;
        linkcord = [linkcord;templinkcord];
        breacc = breacc + 1;
    end

    if breacc >= 10
        transenemat(mastind(k),mastind(k+1)) = 99999;
        transcordcell{mastind(k),mastind(k+1)} = 99999;
        transcostmat(mastind(k),mastind(k+1)) = 99999;
    else
        transenemat(mastind(k),mastind(k+1)) = tempene;
        transcordcell{mastind(k),mastind(k+1)} = linkcord;
        transcostmat(mastind(k),mastind(k+1)) = MILPcost;
    end

    curbestene(1) = curbestene(1) + tempene;
end

% initialising the best energy value at the end of the tour
bestene = curbestene(1);

% initialise the improveflag
improveflag = 1;

while improveflag
    
    % resetting the improve flag
    improveflag = 0;
    
    for i = 1:n-2
        for j = i+2:n
            

 % Initialising the original tour vector orientation
            oldind = mastind(i:j+1);
            % Initialising the intial tour energy
            oldene = 0;

            % Initialising the 2-OPT flipped tour vector orientation
            newind = mastind([i,j:-1:i+1,j+1]);
            % Intialising the 2-OPT flipped tour energy
            newene = 0;

            % Retrieving the energy costs from the transtab
            % and summing the costs for the oldind tour
            for k = 1:(j+1-i)

                % Retrieving the cost of oldin
                tempene =  transenemat(oldind(k),oldind(k+1));
                oldene = oldene + tempene;
            end
            
            % Either retrieving or evalutating the cost of the 2-OPT 
            % flipped tour 
            for k = 1:(j+1-i)

                % If the current vector combination has not been evaluated
                % yet, run the cost function on those two vectors
                if ~any(transcordcell{newind(k),newind(k+1)})
                    [tempene,linkcord,MILPcost] = bin_genet_algo_3D(cords(newind(k),:),cords(newind(k+1),:),popsize,iter,xyrlim);
                    breacc = 0;
                    while (MILPcost > 0) & (breacc < 10)
                        [temptempene,templinkcord,MILPcost] = bin_genet_algo_3D(linkcord(end,:),cords(newind(k+1),:),popsize,iter,xyrlim);
                        tempene = tempene + temptempene;
                        linkcord = [linkcord;templinkcord];
                        breacc = breacc + 1;
                    end
                    if breacc >= 10
                        transenemat(newind(k),newind(k+1)) = 99999;
                        transcordcell{newind(k),newind(k+1)} = 99999;
                        transcostmat(newind(k),newind(k+1)) = 99999;
                    else
                        transenemat(newind(k),newind(k+1)) = tempene;
                        transcordcell{newind(k),newind(k+1)} = linkcord;
                        transcostmat(newind(k),newind(k+1)) = MILPcost;
                    end
                else
                    % If it alreadly has, then take the value from transtab
                    tempene =  transenemat(newind(k),newind(k+1));
                end

                % Add all of the individual costs to the final total cost
                newene = newene + tempene;
            end
    

             % increment the operation iteration counter
            opit = opit + 1;


            % If the old cost is worse than the new cost
            if oldene > newene

                % if the flipped tour is also improved then replace index
                % position i+1 with j
                mastind(i:j+1) = mastind([i,j:-1:i+1,j+1]);

                % Find the cost of the new best tour
                for ii = 1:size(cords,1)-1
                    tempene = transenemat(mastind(ii),mastind(ii+1));
                    curbestene(opit) = curbestene(opit) + tempene;
                end

                bestene = curbestene(opit);

                % Set the improve flag to be true
                improveflag = 1;

            else

                % If no improvement, then the current best is the previous
                % best
                curbestene(opit) = bestene;

            end            
        end
    end
end



newene = 0;
outcords = zeros(N*size(T{1,1},1),3);

for ii = 1:n
    linkcord = transcordcell{mastind(ii),mastind(ii+1)};
    tempene = transenemat(mastind(ii),mastind(ii+1));
    newene = newene + tempene;
    imp = find(any(outcords,2), 1, 'last' );
    if any(imp)
        outcords(imp+1:imp+length(linkcord),:) = linkcord(1:end,:);
    else
        outcords(1:length(linkcord),:) = linkcord;
    end

end 

% return the new paths cordinates
% outcords = outcords(any(outcords,2),:);
% outcords = cords(mastind,:);

end