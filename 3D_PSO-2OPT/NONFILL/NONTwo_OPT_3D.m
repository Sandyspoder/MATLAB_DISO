function [totene,outcords] = NONTwo_OPT_3D(N,cord2s,T,iter,xyrlim)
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

while x < 9
    for i = 1:n-2
        for j = i+2:n

            % finding the cost of Ei,i+1
            if ~any(transposcell{mast(i),mast(i+1)})
                [d11,c11,z11] = NONPSO2Dcostfunctxyz(T,iter,cord2s(mast(i),:),cord2s(mast(i+1),:),xyrlim);
                breacc = 0;
                while (z11 > 0) & (breacc < 10)
                    [d11temp,c11temp,z11] = NONPSO2Dcostfunctxyz(T,iter,c11(end,:),cord2s(mast(i+1),:),xyrlim);
                    d11 = d11 + d11temp;
                    c11 = [c11;c11temp];
                    breacc = breacc + 1;
                end
                if breacc >= 10
                    transposcell{mast(i),mast(i+1)} = 99999;
                    transtormat(mast(i),mast(i+1)) = 99999;
                    transcosmat(mast(i),mast(i+1)) = 99999;
                else
                    transposcell{mast(i),mast(i+1)} = c11;
                    transtormat(mast(i),mast(i+1)) = d11;
                    transcosmat(mast(i),mast(i+1)) = z11;
                end
            else
                d11 = transtormat(mast(i),mast(i+1));
            end

            % finding the cost of Ej,j+1
            if ~any(transposcell{mast(j),mast(j+1)})
                [d12,c12,z12] = NONPSO2Dcostfunctxyz(T,iter,cord2s(mast(j),:),cord2s(mast(j+1),:),xyrlim);
                breacc = 0;
                while (z12 > 0) & (breacc < 10)
                    [d12temp,c12temp,z12] = NONPSO2Dcostfunctxyz(T,iter,c12(end,:),cord2s(mast(j+1),:),xyrlim);
                    d12 = d12 + d12temp;
                    c12 = [c12;c12temp];
                    breacc = breacc + 1;
                end

                if breacc >= 5
                    transposcell{mast(j),mast(j+1)} = 99999;
                    transtormat(mast(j),mast(j+1)) = 99999;
                    transcosmat(mast(j),mast(j+1)) = 99999;
                else
                    transposcell{mast(j),mast(j+1)} = c12;
                    transtormat(mast(j),mast(j+1)) = d12;
                    transcosmat(mast(j),mast(j+1)) = z12;
                end
            else
                d12 = transtormat(mast(j),mast(j+1));
            end

            d1 = d11 + d12;

            % finding the distance of Ei,j
            if ~any(transposcell{mast(i),mast(j)})
                [d21,c21,z21] = NONPSO2Dcostfunctxyz(T,iter,cord2s(mast(i),:),cord2s(mast(j),:),xyrlim);
                breacc = 0;
                while (z21 > 0) & (breacc < 10)
                    [d21temp,c21temp,z21] = NONPSO2Dcostfunctxyz(T,iter,c21(end,:),cord2s(mast(j),:),xyrlim);
                    d21 = d21 + d21temp;
                    c21 = [c21;c21temp];
                    breacc = breacc + 1;
                end
                if (breacc >= 5)
                    transposcell{mast(i),mast(j)} = 99999;
                    transtormat(mast(i),mast(j)) = 99999;
                    transcosmat(mast(i),mast(j)) = 99999;
                else
                    transposcell{mast(i),mast(j)} = c21;
                    transtormat(mast(i),mast(j)) = d21;
                    transcosmat(mast(i),mast(j)) = z21;
                end
            else
                d21 = transtormat(mast(i),mast(j));
            end

            % finding the distance of Ei+1,j+1
            if ~any(transposcell{mast(i+1),mast(j+1)})
                [d22,c22,z22] = NONPSO2Dcostfunctxyz(T,iter,cord2s(mast(i+1),:),cord2s(mast(j+1),:),xyrlim);
                breacc = 0;
                while (z22 > 0) & (breacc < 10)
                    [d22temp,c22temp,z22] = NONPSO2Dcostfunctxyz(T,iter,c22(end,:),cord2s(mast(j+1),:),xyrlim);
                    d22 = d22 + d22temp;
                    c22 = [c22;c22temp];
                    breacc = breacc + 1;
                end
                if (breacc >= 5)
                    transposcell{mast(i+1),mast(j+1)} = 99999;
                    transtormat(mast(i+1),mast(j+1)) = 99999;
                    transcosmat(mast(i+1),mast(j+1)) = 99999;
                else
                    transposcell{mast(i+1),mast(j+1)} = c22;
                    transtormat(mast(i+1),mast(j+1)) = d22;
                    transcosmat(mast(i+1),mast(j+1)) = z22;
                end
            else
                d22 = transtormat(mast(i+1),mast(j+1));
            end

            d2 = d21 + d22;

            % Checking if Ei,j and Ei+1,j+1 is shorter than Ei,i+1 
            % and Ej,j+1

            if d1 > d2
                % if true then replace index position i+1 with j
                mast([i+1,j]) = mast([j,i+1]);
            else
            end

        end
    end
    % increment itteration counter by 1
    x = x + 1;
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

% return the new paths cordinates
% outcords = outcords(any(outcords,2),:);
% outcords = cord2s(mast,:);

end