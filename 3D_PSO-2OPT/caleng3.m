function ene = caleng3(vec)
%% Calculate the total energy of a 3D vector

% Find total nums of checkpoints
checkpointnum = length(vec);

% Intialise the energy needed to pass between each checkpoint array
ene = zeros(checkpointnum,1);

% Calculates energy consumption needed to travel through all checkpoints
for i = 2:checkpointnum
    
    % Calculates baseline time based energy consumption 
    trajtime = (norm(vec(i,:)-vec(i-1,:)) / 3.5);
    ene(i) =  trajtime * 308.709 - 0.852;
    
    % Checks to see if ascending or descending, and calculates the 
    % approximate energy consumption needed
    heitemp = vec(i,3) - vec(i-1,3);

    if  (heitemp >= 0) && (heitemp <= 1)
        ene(i) = ene(i) + 80;
    elseif heitemp > 1
        ene(i) = ene(i) + (heitemp* 315) - 211.167; 
    elseif (heitemp >= -2) && (heitemp < 0)
        ene(i) = ene(i) + 50;
    elseif heitemp < -2
        ene(i) = ene(i) + (-heitemp * 68.956) - 65.183;
    end

    % Energy Cost For Hovering for a second
    ene(i) = ene(i) + (4.917*vec(i,3) + 275.204);

    % Energy Cost For Communications module
    ene(i) = ene(i) + (8.195*trajtime) - 0.0087;

end
 % Sum cost of all checkpoint energy consumptions needed
ene = sum(ene);
end