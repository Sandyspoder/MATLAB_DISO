function T = NonMILPene(cords)

T = 0;

N = length(cords);

for i = 1:N-1
    T = T + horcalene(cords(i,:) - cords(i+1,:));
    T = T + vertcalene(cords(i,3));
end

end

function T = horcalene(vecmotion)
%% Calculate the Energy of A 3D vector path

% Nominal Trajectory Velocity
nomvelo = 3.5;

% Distance of Trajectory motion
dis = norm(vecmotion(1,1:2));

% Horizontal Trajectory Time
trajtime = dis / nomvelo;

% Energy Cost for horizontal motion
T = trajtime*308.709 - 0.85;

% Energy Cost For Communications module
T = T + (8.195*trajtime) - 0.0087;
end

function T = vertcalene(alt)

% Find the change in altitude from the base level
alt = 7.5 - alt;

trajtime = (alt/1);

% Energy cost for vertical motion
% If ascension and decension is less than 1m
if alt < 1

    T = 80 + 50;

% If descension and decension more than 1m
elseif alt >= 1

    T = ((alt * 68.956) - 65.183) + ((alt * 315) - 211.167);
end

% Energy Cost For Hovering for a second
T = T + (4.917*alt + 275.204);

% Energy Cost For Communications module
T = T + (8.195*trajtime) - 0.0087;
end