function  Obstest(fignum,xyrlim,cords,range)
%% Creates a 2D-Enviroment with Obstacles and points of interest

% Fignum is a scalar value corresponding to the figure number
% xyrlim is an nx4 vector contain x pos, y pos, radius and height
% start is a 1x2 vector containing the start and stop point of the drone
% numpoints is a scalar value corresponding to amount of points on the figure
% range is a scalar value corresponding to the limit of x and y values

% Initialise the figure
figure(fignum)

% Makes sure the figure is empty
clf
hold on

% For each obstacle, draw the boundary area
for i = 1:size(xyrlim,1)
    
    % Makes the area 0.8 times smaller
    xboard = [xyrlim(i,1)-(xyrlim(i,3)/sqrt(2)), ...
        xyrlim(i,1)+xyrlim(i,3)/sqrt(2)];
    yboard = [xyrlim(i,2)-(xyrlim(i,3)/sqrt(2)), ...
        xyrlim(i,2)+xyrlim(i,3)/sqrt(2)];
    zboard = [0, xyrlim(i,4)];

    % Setting the new boundary coordinates
    x = [xboard(1) xboard(1) xboard(1) xboard(1);
        xboard(2) xboard(2)  xboard(2)  xboard(2);
        xboard(2) xboard(1) xboard(1)  xboard(2);
        xboard(2) xboard(1) xboard(1)  xboard(2);
        xboard(2) xboard(1) xboard(1)  xboard(2)]';

    y = [yboard(2) yboard(1) yboard(1) yboard(2);
        yboard(2) yboard(1) yboard(1)  yboard(2);
        yboard(1) yboard(1) yboard(1) yboard(1);
        yboard(2)  yboard(2)  yboard(2)  yboard(2);
        yboard(2)  yboard(2)  yboard(1) yboard(1)]';

    z = [zboard(2) zboard(2) zboard(1) zboard(1);
        zboard(2) zboard(2) zboard(1) zboard(1);
        zboard(2) zboard(2) zboard(1) zboard(1);
        zboard(2) zboard(2) zboard(1) zboard(1);
        zboard(2) zboard(2) zboard(2) zboard(2)]';
    
    % Set the colour of the box
    c1 = [0.4 0.4 1];
    c2 = [0, 0.222, 0.37];

    % Draw the area box and circle 
    hold on
    fill3(x,y,z,c1);
    circ = [(xyrlim(i,1)+xyrlim(i,3).*cos(linspace(0,2*pi,50)))',...
        (xyrlim(i,2)+xyrlim(i,3).*sin(linspace(0,2*pi,50)))'];
    hei = 0:0.21:xyrlim(i,4);

    for j=1:length(hei)
        plot3(circ(:,1),circ(:,2),hei(j)*ones(1,50),"Color",c2);
    end
end

% Set the points of interest to be randomly distributed within the range
cords(:,:) = cords;


% Seeing the view of the figure
axis([-range, range, -range, range, 0, range]);

% Plotting the start and stop points
plot3(cords(1,1),cords(1,2),cords(1,3),"x","LineWidth",25, ...
    "MarkerEdgeColor","r");
grid on
hold on

% Plotting all the other points
plot3(cords(2:end-1,1),cords(2:end-1,2),cords(2:end-1,3),"x", ...
    "LineWidth",5,"LineStyle","none","Color",[0.75, 0.2, 0.2]);
grid on;

end
