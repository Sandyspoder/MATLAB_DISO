function [totene,outcords,mastind] = Two_OPT_3D(N,cord2s,T,iter,xyrlim)
%% Perform 2-OPT algorithm on a cordinate system, only in the x,y domain
% will accept the a 3D cordinate system,
% N = number of vector points
% cord2s = array of random 2D vector points

mastind = (1:N);

% setting the iteration counter
x = 1;

% Setting the for loop end condition 
n = N -1;

transposcell = cell(N,N);
transenemat = zeros(N,N);
transcosmat = zeros(N,N);
% checking so see if the itteration counter exceeds 50000

% first run with default orientation, aka the index of the master list
for k = 1:n
    [tor,cor,cost] = PSO2Dcostfunctxyz(T,iter,cord2s(mastind(k),:),cord2s(mastind(k+1),:),xyrlim);
    breacc = 0;
    while (cost > 0) & (breacc < 10)
        [tortemp,cortemp,cost] = PSO2Dcostfunctxyz(T,iter,cor(end,:),cord2s(mastind(k+1),:),xyrlim);
        tor = tor + tortemp;
        cor = [cor;cortemp];
        breacc = breacc + 1;
    end
    if breacc >= 10
        transposcell{mastind(k),mastind(k+1)} = 99999;
        transenemat(mastind(k),mastind(k+1)) = 99999;
    else
        transposcell{mastind(k),mastind(k+1)} = cor;
        transenemat(mastind(k),mastind(k+1)) = tor;
    end
end

while x < 9999
    for i = 1:n-2
        for j = i+2:n
            

 % Initialising the original tour vector orientation
            oldind = mastind(i:j+1);
            % Initialising the intial tour energy
            oldene = 0;

            % Initialising the 2-OPT flipped tour vector orientation
            newind = mastind([i,j:-1:i+1,j+1]);
            % Intialising the 2-OPT flipped tour energy
            newene = 0;

            % Retrieving the energy costs from the transtab
            % and summing the costs for the oldind tour
            for k = 1:(j+1-i)

                % Retrieving the cost of oldin
                tempene =  transcosmat(oldind(k),oldind(k+1));
                oldene = oldene + tempene;
            end
            
            % Either retrieving or evalutating the cost of the 2-OPT 
            % flipped tour 
            for k = 1:(j+1-i)

                % If the current vector combination has not been evaluated
                % yet, run the cost function on those two vectors
                if ~any(transposcell{newind(k),newind(k+1)})
                    [tempene,linkcord,MILPcost] = PSO2Dcostfunctxyz(T,iter,cord2s(newind(i),:),cord2s(newind(i+1),:),xyrlim);
                    breacc = 0;
                    while (MILPcost > 0) & (breacc < 10)
                        [temptempene,templinkcord,MILPcost] = PSO2Dcostfunctxyz(T,iter,linkcord(end,:),cord2s(newind(i+1),:),xyrlim);
                        tempene = tempene + d11temp;
                        linkcord = [linkcord;templinkcord];
                        breacc = breacc + 1;
                    end
                    if breacc >= 10
                        transposcell{newind(i),newind(i+1)} = 99999;
                        transenemat(newind(i),newind(i+1)) = 99999;
                        transcosmat(newind(i),newind(i+1)) = 99999;
                    else
                        transposcell{newind(i),newind(i+1)} = c11;
                        transenemat(newind(i),newind(i+1)) = d11;
                        transcosmat(newind(i),newind(i+1)) = z11;
                    end
                else
                    % If is alreadly has, then take the value from transtab
                    tempene =  transenemat(newind(k),newind(k+1));
                end

                % Add all of the individual costs to the final total cost
                newene = newene + tempene;
            end








            % finding the cost of Ei,i+1
            if ~any(transposcell{mastind(i),mastind(i+1)})
                [d11,c11,z11] = PSO2Dcostfunctxyz(T,iter,cord2s(mastind(i),:),cord2s(mastind(i+1),:),xyrlim);
                breacc = 0;
                while (z11 > 0) & (breacc < 10)
                    [d11temp,c11temp,z11] = PSO2Dcostfunctxyz(T,iter,c11(end,:),cord2s(mastind(i+1),:),xyrlim);
                    d11 = d11 + d11temp;
                    c11 = [c11;c11temp];
                    breacc = breacc + 1;
                end
                if breacc >= 10
                    transposcell{mastind(i),mastind(i+1)} = 99999;
                    transtormat(mastind(i),mastind(i+1)) = 99999;
                    transcosmat(mastind(i),mastind(i+1)) = 99999;
                else
                    transposcell{mastind(i),mastind(i+1)} = c11;
                    transtormat(mastind(i),mastind(i+1)) = d11;
                    transcosmat(mastind(i),mastind(i+1)) = z11;
                end
            else
                d11 = transtormat(mastind(i),mastind(i+1));
            end

            % finding the cost of Ej,j+1
            if ~any(transposcell{mastind(j),mastind(j+1)})
                [d12,c12,z12] = PSO2Dcostfunctxyz(T,iter,cord2s(mastind(j),:),cord2s(mastind(j+1),:),xyrlim);
                breacc = 0;
                while (z12 > 0) & (breacc < 10)
                    [d12temp,c12temp,z12] = PSO2Dcostfunctxyz(T,iter,c12(end,:),cord2s(mastind(j+1),:),xyrlim);
                    d12 = d12 + d12temp;
                    c12 = [c12;c12temp];
                    breacc = breacc + 1;
                end

                if breacc >= 5
                    transposcell{mastind(j),mastind(j+1)} = 99999;
                    transtormat(mastind(j),mastind(j+1)) = 99999;
                    transcosmat(mastind(j),mastind(j+1)) = 99999;
                else
                    transposcell{mastind(j),mastind(j+1)} = c12;
                    transtormat(mastind(j),mastind(j+1)) = d12;
                    transcosmat(mastind(j),mastind(j+1)) = z12;
                end
            else
                d12 = transtormat(mastind(j),mastind(j+1));
            end

            d1 = d11 + d12;

            % finding the distance of Ei,j
            if ~any(transposcell{mastind(i),mastind(j)})
                [d21,c21,z21] = PSO2Dcostfunctxyz(T,iter,cord2s(mastind(i),:),cord2s(mastind(j),:),xyrlim);
                breacc = 0;
                while (z21 > 0) & (breacc < 10)
                    [d21temp,c21temp,z21] = PSO2Dcostfunctxyz(T,iter,c21(end,:),cord2s(mastind(j),:),xyrlim);
                    d21 = d21 + d21temp;
                    c21 = [c21;c21temp];
                    breacc = breacc + 1;
                end
                if (breacc >= 5)
                    transposcell{mastind(i),mastind(j)} = 99999;
                    transtormat(mastind(i),mastind(j)) = 99999;
                    transcosmat(mastind(i),mastind(j)) = 99999;
                else
                    transposcell{mastind(i),mastind(j)} = c21;
                    transtormat(mastind(i),mastind(j)) = d21;
                    transcosmat(mastind(i),mastind(j)) = z21;
                end
            else
                d21 = transtormat(mastind(i),mastind(j));
            end

            % finding the distance of Ei+1,j+1
            if ~any(transposcell{mastind(i+1),mastind(j+1)})
                [d22,c22,z22] = PSO2Dcostfunctxyz(T,iter,cord2s(mastind(i+1),:),cord2s(mastind(j+1),:),xyrlim);
                breacc = 0;
                while (z22 > 0) & (breacc < 10)
                    [d22temp,c22temp,z22] = PSO2Dcostfunctxyz(T,iter,c22(end,:),cord2s(mastind(j+1),:),xyrlim);
                    d22 = d22 + d22temp;
                    c22 = [c22;c22temp];
                    breacc = breacc + 1;
                end
                if (breacc >= 5)
                    transposcell{mastind(i+1),mastind(j+1)} = 99999;
                    transtormat(mastind(i+1),mastind(j+1)) = 99999;
                    transcosmat(mastind(i+1),mastind(j+1)) = 99999;
                else
                    transposcell{mastind(i+1),mastind(j+1)} = c22;
                    transtormat(mastind(i+1),mastind(j+1)) = d22;
                    transcosmat(mastind(i+1),mastind(j+1)) = z22;
                end
            else
                d22 = transtormat(mastind(i+1),mastind(j+1));
            end

            d2 = d21 + d22;

            % Checking if Ei,j and Ei+1,j+1 is shorter than Ei,i+1 
            % and Ej,j+1

            if d1 > d2
                % if true then replace index position i+1 with j
                mastind([i+1,j]) = mastind([j,i+1]);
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
    cor = transposcell{mastind(ii),mastind(ii+1)};
    tor = transtormat(mastind(ii),mastind(ii+1));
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
% outcords = cord2s(mastind,:);

end