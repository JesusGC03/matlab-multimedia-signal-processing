clear variables;
close all;

fprintf('\n-----------------------------\nTEST de funciones Diferencia/Reconstruccion\n-----------------------------\n');
err = 0;

plano0 = zeros(64,64);
plano1 = 128.*ones(64,64);
plano2 = 256.*ones(64,64);
d1 = -128.*ones(64,64);
d2 = 0.*ones(64,64);
d3 = 128.*ones(64,64);

[diff1] = diferenciaIm({plano0,plano0,plano0},{plano1,plano1,plano1});
if(checkMatrix(diff1{1},d1)==1 || checkMatrix(diff1{2},d1)==1 || checkMatrix(diff1{3},d1)==1)   
     fprintf('\nERROR en TEST Diferencia/Reconstruccion #1');
     err = 1; 
else
     fprintf('\nTEST Diferencia/Reconstruccion #1 CORRECTO');
end

[diff2] = diferenciaIm({plano0,plano1,plano2},{plano1,plano1,plano1});
if(checkMatrix(diff2{1},d1)==1 || checkMatrix(diff2{2},d2)==1 || checkMatrix(diff2{3},d3)==1)   
     fprintf('\nERROR en TEST Diferencia/Reconstruccion #2');
     err = 1; 
else
     fprintf('\nTEST Diferencia/Reconstruccion #2 CORRECTO');
end

[diff3] = reconstruyeIm({plano1,plano1,plano1},diff2);
if(checkMatrix(diff3{1},plano0)==1 || checkMatrix(diff3{2},plano1)==1 || checkMatrix(diff3{3},plano2)==1)   
     fprintf('\nERROR en TEST Diferencia/Reconstruccion #3');
     err = 1; 
else
     fprintf('\nTEST Diferencia/Reconstruccion #3 CORRECTO');
end
