function [different] = checkMatrix(m1,m2)

sizeM1=size(m1);
sizeM2=size(m2);

if(sum(sum(sizeM1~=sizeM2)))
    fprintf('\n!Tamano de matrices incorrecto!\n');
    different = 1;
    return;
end

if(sum(sum(sum(m1~=m2)))==0)
    different=0; 
else
    different=1;
end

