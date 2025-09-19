function gen = initgen(poppgroup,groups,lengthgene)
%% Creates a Cell of length 'poppgroup'x'groups' and inputs of length 'lengthgene'


% Initialising the generation
gen = cell(poppgroup,groups);

% Creates the random values ranging from -1 to 1 and inputs them into
% each cell 'lenghtgene' amount of times, given each cell
for j = 1:groups
    for i = 1:poppgroup
        gen{i,j} = [rand(lengthgene,1).*1-0.5,rand(lengthgene,1).*1-0.5,rand(lengthgene,1)*0.4-0.2];
    end
end
end
