function binencode = decxyztobin(decvec,numbits,lowlim,uplim)
% Converting any decimal value to binary , given upper and lower limit
% values and the total number of bits required

% Finding the total amount of decimal values in the invec matrix
[C,R] = size(decvec);

% Intialising the output binary vector
binencode = zeros(1,C*R*numbits);

% Finding the step size for the binary value
bindiff = (uplim - lowlim)/ (2^numbits -1);

% Converting the decimal value to a integer value, to simply the binary to
% decimal calculation
bindig = round((decvec - lowlim)/bindiff);

% Selecting the decimal value loop
for ii = 1:R*C

    % Creating the corresponding binary equivalent of the decimal value
    % loop

    % Initialising the lsb index position
    jj = numbits;

    % Checking to see if any remainder can be calculated
    while bindig(ii) ~= 0

        % Finds the remainder of the decimal value
        binencode(1,((ii-1)*numbits)+jj) = mod(bindig(ii),2);

        % Rounds the value down, if the value is not an integer
        bindig(ii) = floor(bindig(ii)/2);

        % move the index position left by 1
        jj = jj - 1;
    end

end


end