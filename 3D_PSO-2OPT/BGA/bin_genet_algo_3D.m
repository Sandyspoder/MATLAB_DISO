function [bestor,bestgen,bestfitns] = bin_genet_algo_3D(startcord,stopcord,popsize,iterations,xyrlim)
%% Generates an output path created using a genetic algorithem

numbit = 8;
numvars = 20; 
lowlim = -0.1;
uplim = 0.1;
perkeep = 20/100;
permut = 0.02;
survivors = perkeep * popsize;
totnumbit = numvars * numbit * 3;
mutatebit = permut * totnumbit;

% Initialise the initial generation variables
initgen = initialisegen(popsize,totnumbit);
initgenencode = cell(popsize,1);

for ii = 1:popsize
    initgenencode{ii,1} = binxyztodec(initgen(ii,:),numbit,lowlim,uplim);
end 

initgenfitns = zeros(popsize,1);

% Initialise the children variables, , knowing their size from the
% non-unique combination formula
childs = zeros(survivors,totnumbit);
adults = zeros(survivors,totnumbit);

% Finding the initial fitness of the initial generation
for jj = 1:popsize
    [initgenfitns(jj),~,~] = costfunctxyz(startcord,stopcord,initgenencode{jj,:},xyrlim);
end

% Setting the break condition for the generation itteration while loop
itercount = 0;
while itercount <= iterations
    itercount = itercount + 1;

    % Extracting the paths from the intialgen population, and performing
    % the Non-Wrapping Order Crossover operation, this is the mating phase
    count = 1;
    kk = 1;
    while (count <= survivors)&&(kk <= popsize-1)
       ll = kk + 1;
        while (count < survivors)&&(ll <= popsize) 
            [childs(count,1:totnumbit),childs(count+1,1:totnumbit)] = twopointcross(initgen(kk,:),initgen(ll,:));
            ll = ll + 1;
            count = count + 2;
        end
        kk = kk + 1;
    end

    % Performing Reverse-Sequence Mutation operation , this is the mutation
    % phase
    for mm = 1:2:(size(childs,1))
        [adults(mm,:),adults(mm+1,:)] = bitmut(childs(mm,:),childs(mm+1,:),mutatebit,totnumbit);
    end

    % Performing the Roulette Wheel Selection operation, this is to find
    % the fitness of the new adults
    [newgen,newgenfitns] = RWS(adults,startcord,stopcord,xyrlim);

    % Performing the selection process with elitism, this is the new
    % generation that will repeat the previous steps with
    [initgen,initgenfitns] = elitism(initgen,initgenfitns,newgen,newgenfitns,popsize);

end

% After finding 'iterations' amount of generations, I will take the best
% path found in the last generation as the best.

finaldec = binxyztodec(initgen(1,:),numbit,lowlim,uplim);
[bestfitns,bestgen,bestor] = costfunctxyz(startcord,stopcord,finaldec,xyrlim);
% bestgen = initgen(1,:);
% bestfitns = initgenfitns(1);
end

function [newgen,newgenfitns] = elitism(oldpop,oldpopfitns,newpop,newgenfitns,popsize)
%% Generates a new generation based upon the old and new populations

% Initialise the new pop length variable
[N,~] = size(newpop);


[orderedpopfitns,indx] = sort([oldpopfitns;newgenfitns],1,"ascend");
pops = [oldpop;newpop];
orderedpop = pops(indx,:);

newgenfitns = orderedpopfitns(1:end <= popsize);
newgen = orderedpop(1:end <= popsize,:);


end  

function [survivors,survivalfitns] = RWS(candidates,startcor,stopcor,xyrlim)
%% Performs the Roulette Wheel Selection, selection Algorithm
% Input : Cell array of candidate solutions to TSP
% Output : Cell array of suriving TSP solustions (based off the RWS fitness
% function)

numbits = 8;
numvars = 20; 
lowlim = -0.1;
uplim = 0.1;

% Initialising the length variable
[N,~] = size(candidates);

% Initialising encodedcandidates variable
encand = cell(N,1);

% Initialising the fitness variable
fitns = zeros(N,1);

for jj= 1:N
    encand{jj,1} = binxyztodec(candidates(jj,:),numbits,lowlim,uplim);
end 

% finding the fitness(cost) of each candidate
for ii = 1:N
    [fitns(ii,1),~,~] = costfunctxyz(startcor,stopcor,encand{ii,1},xyrlim);
end 

% sorting the fitnesses, so that the lower values are first
[fitnsort,fitndx] = sort(fitns,1,"ascend");

% finding the sum of all costs, as to aid with weighting the candidates
sumfitns = sum(fitns);

% finding the relative probability for a specific solution 
prob = (fitnsort/sumfitns);
cumprob = cumsum(prob);

% Finding a random value to select the upperbound of survivors
randprob  = 0.2;
survivalfitns = fitns(fitndx(randprob >= cumprob),1);
survivors = candidates(fitndx(randprob >= cumprob),:);



end 
function [c1,c2] = bitmut(p1,p2,totbitmut,totnumbit)
%% Performs the Bit Wise Mutation , mutation algorithm
% Inputs : p1 and p2
% Outpus : Corresponding c1 and c2, 

% Initialising the children variables
c1 = p1;
c2 = p2;

mutmat = ceil(rand(1,ceil(totbitmut)).*totnumbit);

c1(mutmat) = ~p1(mutmat);
c2(mutmat) = ~p2(mutmat);

end 

function [c1,c2] = twopointcross(p1,p2)
%% Performs the Two Point Crossover , crossover algorithm
% Inputs : P1 and P2
% Outpus : Corresponding C1 and C2

% Intialising the length variable
N = length(p1);

% Creating the three segments
ab = sort(ceil(rand(1,2)*N),"ascend");
a = ab(1);
b = ab(2);


% Combining the non-zero elements of the first section, the middle, and
% the non-zero elements of the last section.
c1 = [p1(1,1:a-1),p2(1,a:b),p1(1,b+1:end)];
c2 = [p2(1,1:a-1),p1(1,a:b),p2(1,b+1:end)];
end 

function x = calleng2(vec)
%% Calculate the total length of a 2D vector

% Calculate the total length of a 3D vector
mai = length(vec);
x = zeros(mai,1);

for i = 2:mai
    if (vec(i,3)-vec(i-1,3) < 1) && (vec(i,3) - vec(i-1,3) > -1)
        x(i) =  ((((sqrt((vec(i,1)-vec(i-1,1)).^2 + (vec(i,2)-vec(i-1,2)).^2)/ 3.5) * 308.709) - 0.852)) ...
            + 100;
    elseif vec(i,3) - vec(i-1,3) > 1
        x(i) = ((((sqrt((vec(i,1)-vec(i-1,1)).^2 + (vec(i,2)-vec(i-1,2)).^2)/ 3.5) * 308.709) - 0.852)...
            + abs((((vec(i,3)-vec(i-1,3)) * 315) - 211.167)));
    elseif vec(i,3) - vec(i-1,3) < -1
        x(i) = ((((sqrt((vec(i,1)-vec(i-1,1)).^2 + (vec(i,2)-vec(i-1,2)).^2)/ 3.5) * 308.709) - 0.852)...
            + abs((((vec(i,3)-vec(i-1,3)) * 68.956) - 65.183)));
    end
end

x = sum(x);
end