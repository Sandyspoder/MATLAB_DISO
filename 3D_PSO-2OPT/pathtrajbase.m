function path = pathtrajbase(cord3s,xyrlim)
%% Creates the non-MILP avoidance path
    % Calculates safe height 
    safehei = max(xyrlim(:,4)) + 0.4;

    % Calculates amount of checkpoints
    n = length(cord3s);

    % Initialise empty route array
    path = zeros(((n-2)*3)+2,3);
    x = 0;

    % Set the start and end point of the route to the first and last
    % checkpoint
    path([1 end],:) = cord3s([1 end],:);
    for i = 2:1:n-1

        % Traverse to the x,y cordinates in the safe height above of the 
        % current checkpoint
        path(i+x,:) = [cord3s(i,[1 2]), safehei];
        
        % Traverse down to the z axis to the checkpoint
        path(i+x+1,:) = cord3s(i,[1 2 3]);

        % Traverse back to the x,y cordinates in the safe height above of 
        % the current checkpoint
        path(i+x+2,:) = [cord3s(i,[1 2]), safehei];
        x = x + 2;
    end 
    
end 