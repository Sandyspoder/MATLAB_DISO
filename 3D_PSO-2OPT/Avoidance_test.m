%% Test is only to valid PS0 obstacle avoidance
% Shows how adding obstacles will change the trajectory of the drone

%% Initialising values and parameters in this section

% Initialise and clear figures
figure(1)
clf
figure (2)
clf
figure (3)
clf


% Set initial obstacle x, y, z and radius values
xyzrobs = [0, 0, 3, 7];

% Sets initial generation parameters
numsteps = 20;
totnum = 40;
numlocal = 1;

% Sets PSO parameter values
maxcount = 80;


% sets cordinates for start and stop values checkpoints 
cords3 = [0, -5, 3;
          0,  5, 7];

%% Running the main algorithm

% Initialises first generations for PSO
gen1 = initgen(totnum,numlocal,numsteps);

% Modifies figure 1 to show obstacle 
Obstest(1,xyzrobs,cords3,10);

% Performs the PSO algorithm on the first generation, using the obstacles
% in the variable xyzrobs
figure(1)
[ene_PSO_Obs,route,~,bestbest]= PSO2Dcostfunctxyz(gen1, ...
    maxcount, ...
    cords3(1,:) ...
    ,cords3(2,:) ...
    ,xyzrobs);

% Plotting cordinates for PSO optimised path, with obstacles
plot3(route(:,1),route(:,2),route(:,3),"LineWidth",2, ...
    "Color","yellow", "LineStyle","-");

% Defining 3D view box limits and labels for drone path, with obstacles
axis([-7.5, 7.5, -7.5, 7.5, 0, 7.5]);
grid on 
title('Trajectory link using PSO, with an obstacle');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
hold off

% Performs the PSO algorithm on the first generation, using an 
% insignificant obstacle
figure(2)
[ene_PSO_No_Obs,pos2,ccc2,bestbest2]= PSO2Dcostfunctxyz(gen1, ...
    maxcount, ...
    cords3(1,:), ...
    cords3(2,:), ...
    [10,10,0,0]);

%% Plots
% Showing obstacle boundaries using red columns
plot3(cords3(:,1),cords3(:,2),cords3(:,3),"x","LineWidth",25, ...
    "MarkerEdgeColor","r");
hold on 
% Plotting cordinates for PSO optimised path, without obstacles
plot3(pos2(:,1),pos2(:,2),pos2(:,3),"LineWidth",2, ...
    "Color","yellow", "LineStyle","-");

% Defining 3D view box limits and labels for drone path, without obstacles
axis([-7.5, 7.5, -7.5, 7.5, 0, 7.5]);
grid on 
title('Trajectory link using PSO, with no obstacle');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
hold off

% Performing line animation on both the drone routes
figure(1)
h = animatedline;
hold on
for i = 1:length(route)
addpoints(h,route(i,1),route(i,2),route(i,3))
pause(0.15);
end 
hold off

figure(2)
h = animatedline;
hold on
for i = 1:length(pos2)
addpoints(h,pos2(i,1),pos2(i,2),pos2(i,3))
pause(0.15);
end 
hold off

% Showing how the PSO improves it cost function over every new generation
figure(3)
plot(bestbest);
grid;
title('Trajectory link using PSO, with an obstacle');
xlabel('Iteration Count');
ylabel('MILP cost function value');