%% This file compairs the average energy consumption of the routing schemes

%% Initialising values and parameters in this section

% Initialise and clear figures
figure(5)
clf
figure (6)
clf

% Number of different enviroments to be iterated over(is more than 1)
numdiffgraphs = 2; 

% Initialising the energys found variables
energys = zeros(numdiffgraphs,3);

% Set the intial enviroment x,y,z range boundaries
range = 10;

% Set number of checkpoints in the enviroment
numpoints = 3;

% Set obstacle x, y, z and radius values
xyzrobs = [-2.5, 2.5, 2, 7.1;
        -2.5, -2.5, 2, 7.1;
        2.5, 2.5, 2, 7.1;
        2.5, -2.5, 2, 7.1;
        -2.5, 7.5, 2, 7.1;
        -2.5, -7.5, 2, 7.1;
        2.5, -7.5, 2, 7.1;
        2.5, 7.5, 2, 7.1;
        -7.5, 7.5, 2, 7.1;
        -7.5, 2.5, 2, 7.1;
        -7.5, -2.5, 2, 7.1;
        -7.5, -7.5, 2, 7.1;
        7.5, 7.5, 2, 7.1;
        7.5, 2.5, 2, 7.1;
        7.5, -2.5, 2, 7.1;
        7.5, -7.5, 2, 7.1];


% Sets initial generation parameters
numsteps = 20;
totnum = 40;
numlocal = 1;

% Sets PSO parameter values
maxcount = 80;

%% Running the main loop

% creating numdiffgraphs of randomly generated enviroments and running the
% algorithms over them
for i = 1:numdiffgraphs


    % Initialises first generations for PSO
    gen1 = initgen(totnum,numlocal,numsteps);

    % Generating obstacles and checkpoints within the defined enviroment
    cords3 = make3Dobsrand(1,xyzrobs,numpoints,range);

    % Perfoms the TWO_OPT_PSO_3D algorithm
    [ene_2OPT_MILP_OBS,~,mastind,~] = Two_OPT_PSO_3D(numpoints+2, ...
        cords3, ...
        gen1, ...
        maxcount, ...
        xyzrobs);

    % Performs a simplified energy calculation for no-obstacle avoidance
    % energy consumption
    [ene_2OPT_NO_OBS] = caleng3(cords3(mastind,:));

    % Performs a simplified energy calculation for the non-MILP obstacle
    % avoidance algorithm energy consumption
    [ene_2OPT_NON_MILP_OBS] = NonMILPene(cords3(mastind,:));
    
    % Updates the final energy usages for all three schemes
    energys(i,:)  = [ene_2OPT_NO_OBS, ...
        ene_2OPT_NON_MILP_OBS, ...
        ene_2OPT_MILP_OBS];
end

%% Plots 

figure(5)
bar(energys)
title("Total Energy Of Algorithms");
xlabel("Paths");
ylabel("Total Energy");
legend(["No-Obstacle Avoidance","Non-MILP Obstacle Avoidance","MILP Obstacle Avoidance"]);

figure(6)
meandis = mean(energys);
bar(meandis);
title("Average Energy Of Algorithms");
xlabel("Non-OBS     Non-MILP-OBS     MILP-OBS");
ylabel("Average Energy");
