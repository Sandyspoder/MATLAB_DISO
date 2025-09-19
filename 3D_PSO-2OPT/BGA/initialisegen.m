function gen = initialisegen(poppgroup,lengthgene)
% Generate poppgroup amount of lenghtgenes

gen = zeros(poppgroup,lengthgene);
    for i = 1:poppgroup
        gen(i,:) = rand(1,lengthgene)>0.5;
    end
end 