function [costval,posit,T] = costfunctxyz(startcord,endcord,forces,xyrlim)
%% Finds an cost, postition and velocity of a given torque input 

% startcord is a 1x2 vector containing the x and y cord of the startpostion
% endcord is a 1x2 vector containing the x and y cord of the end postion
% forces is a nx2 matrix containing x and y torques
% xlim is an nx2 matrix containing the x-axis points of a square
% ylim is an nx2 matrix containing the y-axis points of a square

% Initialising the mass and timestep variables 
mass = 1;
tstep = 1;

% forces(forces(:,1)>1) = 1; forces(forces(:,1)<-1) = -1;
% forces(forces(:,2)>1) = 1; forces(forces(:,2)<-1) = -1;

% Unpacking the forces into accelerations 
accel = [forces(:,1),forces(:,2),forces(:,3)]./mass; 

% Initialising the velocity and postion variables , matrices are one bigger
% to compensate for the initial postion values being unchanged
velo = zeros(size(forces)+[1,0]);
posit = zeros(size(forces)+[1,0]);

% Initialising the starting postion in the postion maxtrix
posit(1,:) = startcord; 

% Finding the velocity and postion matrices, by using discretisation
for i = 2:length(forces)+1
    % Updating the current postion based upon the previous velocity and
    % acceleration
    velo(i,:) = velo(i-1,:) + (accel(i-1,:).*tstep);

    % Capping the velocity to be -1 or 1
    velo(i,velo(i,:)>1) = 1;
    velo(i,velo(i,:)<-1) = -1;

    % Updating the current postion based upon the previous velocity
    posit(i,:) = posit(i-1,:) + (velo(i-1,:).*tstep);
end

% Initialising the inout variable, 'inside(range)outside(boundary)',
% meaning points that have been generated inside an obstacle
inout = zeros(length(posit),size(xyrlim,1));

% Checking to see if any of the postions are inside an obstacle
for j = 1:size(xyrlim,1)
inout(:,j) = (vecnorm(posit(:,1:2)-xyrlim(j,1:2),2,2)<xyrlim(j,3))...
        &(posit(:,3)<xyrlim(j,4));
end

% Initialising the outout variable, 'outside(range)inside(boundary)',
% meaning the postions are outside the range 
outin = any([(posit(:,1)<-10)|(posit(:,1)>10),...
    (posit(:,2)<-10)|(posit(:,2)>10),...
    (posit(:,3)<0)|(posit(:,3)>10)],2);

% Finding the distance from the postion to the endposition
% [disval,ind] = min(sum(abs(posit-endcord),2));
disval = sum(abs(posit(end,:)-endcord));
[~,ind] = min(sum(abs(posit-endcord),2));

% If the distance from the end is more than 1m, use this cost
if disval >= 1

    trajtime = sum(abs(velo(1:ind-1,1:2)),"all") / 3.5;
    T = trajtime*308.709 - 0.85;
    posvelo = velo(:,3) > 0;

    temphei1 = sum(velo(posvelo,3),"all");
    temphei2 = sum(abs(velo(~posvelo,3)),"all");

    if  (temphei1 >= 0) && (temphei1 <= 1)
        T = T + 80;
    elseif temphei1 > 1
        T = T + (temphei1 * 315) - 211.167;
    end 

    if (temphei2 >= 0) && (temphei2 <= 2)
        T = T + 50;
    elseif temphei2 > 2
        T = T + (temphei2 * 68.956) - 65.183;
    end

     % Energy Cost For Hovering for a second
    T = T + (4.917*posit(end,3) + 275.204);

    % Energy Cost For Communications module
    T = T + (8.195*trajtime) - 0.0087;

    costval = (disval) + ...
        any(outin,"all")*20+ ...
        any(inout,"all")*20;

% If the distance from the end is less than 1m, use this costset the
% distance after that time to be end position
elseif  disval < 1
    
    if ind == 1
        
        posit(1,:) = startcord; posit(2,:) = endcord;

    else

        % Set the position after distance < 1 to be end position
        posit(ind,:) = endcord(1,:); posit = posit(1:ind,:);
        % posit(ind:end,:) = repmat(endcord(1,:),numel(ind:length(posit)),1);
    end

    trajtime = sum(abs(velo(1:ind-1,1:2)),"all") / 3.5;

    T = trajtime*308.709 - 0.85;
    posvelo = velo(1:ind-1,3) > 0;

    temphei1 = sum(velo(posvelo,3),"all");
    temphei2 = sum(abs(velo(~posvelo,3)),"all");

    if  (temphei1 >= 0) && (temphei1 <= 1)
        T = T + 80;
    elseif temphei1 > 1
        T = T + (temphei1 * 315) - 211.167;
    end 

    if (temphei2 >= 0) && (temphei2 <= 2)
        T = T + 50;
    elseif temphei2 > 2
        T = T + (temphei2 * 68.956) - 65.183;
    end

    % Energy Cost For Hovering for a second
    T = T + (4.917*posit(end,3) + 275.204);

    % Energy Cost For Communications module
    T = T + (8.195*trajtime) - 0.0087;


    costval = -20 + ...
        T/200 + ...
        any(outin,"all")*20+ ...
        any(inout,"all")*20;


end


% costval = (disval)*10 + ...
%     sum(abs(endcord - startcord))/sum(abs(posit(end,:))) + ...
%     ind/10 + ...
%     sum(outout,"all")*1000 + ...
%     sum(inout,"all")*1000 + ...
%     + sum(abs(forces(1:ind-1,:)),"all")/10;
%     + ind/1000 + sum(abs(forces(1:ind-1,:)),"all")...
%     + sum(abs(velo(ind,:)))*10 + sum(inout,"all")*200;
end
