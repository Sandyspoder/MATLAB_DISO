function [totene,outcords] = NONFILLTwo_OPT_3D(N,cord2s,T,iter,xyrlim)
%% Perform 2-OPT algorithm on a cordinate system, only in the x,y domain
% will accept the a 3D cordinate system,
% N = number of vector points
% cord2s = array of random 2D vector points

mast = (1:N);

% setting the iteration counter
x = 1;

% Setting the for loop end condition 
n = N -1;

transposcell = cell(N,N);
transtormat = zeros(N,N);
transcosmat = zeros(N,N);
% checking so see if the itteration counter exceeds 50000

% first run with default orientation, aka the index of the master list
for k = 1:n
    [tor,cor,cost] = NONPSO2Dcostfunctxyz(T,iter,cord2s(mast(k),:),cord2s(mast(k+1),:),xyrlim);
    breacc = 0;
    while (cost > 0) & (breacc < 10)
        [tortemp,cortemp,cost] = NONPSO2Dcostfunctxyz(T,iter,cor(end,:),cord2s(mast(k+1),:),xyrlim);
        tor = tor + tortemp;
        cor = [cor;cortemp];
        breacc = breacc + 1;
    end
    if breacc >= 10
        transposcell{mast(k),mast(k+1)} = 99999;
        transtormat(mast(k),mast(k+1)) = 99999;
    else
        transposcell{mast(k),mast(k+1)} = cor;
        transtormat(mast(k),mast(k+1)) = tor;
    end
end

totene = 0;
outcords = zeros(N*size(T{1,1},1),3);

for ii = 1:n
    cor = transposcell{mast(ii),mast(ii+1)};
    tor = transtormat(mast(ii),mast(ii+1));
    totene = totene + tor;
    imp = find(any(outcords,2), 1, 'last' );
    if any(imp)
        outcords(imp+1:imp+length(cor),:) = cor(1:end,:);
    else
        outcords(1:length(cor),:) = cor;
    end

end 

end 