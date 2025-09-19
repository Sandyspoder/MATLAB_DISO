function xyzdecmat = binxyztodec(binvec,numbits,lowlim,uplim)
% Converting any binary xyz value to decimal xyz values , given upper and lower limit
% values and the total number of bits required

% Finding the total number of binary values in the binary vector
[C,R] = size(binvec);
colls = 3;
rowws = C*R/(numbits*3);

% Initialising the xyz decimal value 
xyzdecmat = zeros(rowws,colls);

% Finding the step size for the binary value
bindiff = (uplim - lowlim)/ (2^numbits - 1);

binmulmat=(2.^[numbits-1:-1:0]')*bindiff;

for ii = 0:colls-1
    for jj = 0:rowws-1
        xyzdecmat(jj+1,ii+1) = lowlim + (binvec((rowws*ii+jj)*numbits...
            +1:(rowws*ii+jj)*numbits+8) * binmulmat);
    end
end



end 