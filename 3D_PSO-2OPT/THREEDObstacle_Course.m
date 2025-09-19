%% Shows the paths for the PSO 2-OPT, non-MILP and non-avoidance routes

%% Initialising values and parameters in this section

% Initialise and clear figures
figure(1)
clf
figure (2)
clf
figure (3)
clf
clear
tic

rng(1);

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
maxcount = 100;


%% Running the main algorithm

% Initialises first generations for PSO
T = initgen(totnum,numlocal,numsteps);

% Generating obstacles and checkpoints within the defined enviroment
cords3 = make3Dobsrand(1,xyzrobs,numpoints,range);


% Perfoms the TWO_OPT_PSO_3D algorithm
[ene_2OPT_MILP_OBS,route,mastind,~] = Two_OPT_PSO_3D(numpoints+2,cords3,T,maxcount,xyzrobs);

% Performs a simplified energy calculation for no-obstacle avoidance
% energy consumption
[ene_2OPT_NO_OBS] = caleng3(cords3(mastind,:));

% Performs a simplified energy calculation for the non-MILP obstacle
% avoidance algorithm energy consumption
[ene_2OPT_NON_MILP_OBS] = NonMILPene(cords3(mastind,:));

% Defines the route for the non-MILP obstacle avoidance algorithm
[baseroute] = pathtrajbase(cords3(mastind,:),xyzrobs);

% Removes an null or empty values in the route
route = route(any(route,2),:);

% Re-arranges the initial checkpoints to the optimised route
cords3 = cords3(mastind,:);
toc
%% Plots

% Displays the PSO 2OPT route
figure (1)
plot3(route(:,1),route(:,2),route(:,3),"Color",'yellow',"LineWidth",2);
title('Trajectory Using the 2-OPT PSO Algorithm, With obstacles');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
axis([-range,range,-range,range,0,range]);
hold off

% Displays the non avoidance route
Obstest(2,xyzrobs,cords3,range);
plot3(baseroute(:,1),baseroute(:,2),baseroute(:,3),"Color",'yellow',"LineWidth",2);
title('Trajectory Using the 2-OPT Algorithm, With obstacles');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
axis([-range,range,-range,range,0,range]);
hold off

% Displays the non-MILP avoidance route
Obstest(3,xyzrobs,cords3,range)
plot3(cords3(:,1),cords3(:,2),cords3(:,3),"Color",'yellow',"LineWidth",2);
title('Trajectory Using the 2-OPT Algorithm, With NO obstacles');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
axis([-range,range,-range,range,0,range]);
hold off

% Performing line animation on the PSO drone route
figure(1)
scratch = animatedline("Color",'red',"LineWidth",3);
for ii = 1:length(route)
    addpoints(scratch,route(ii,1),route(ii,2),route(ii,3));
    pause (0.15);
    drawnow;
end
hold off