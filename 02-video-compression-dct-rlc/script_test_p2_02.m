clear variables;
close all;

fprintf('\n-----------------------------\nTEST de funciones dctQ/idctQ\n-----------------------------\n');
err = 0;

matrizQ=[16 11 10 16 24 40 51 61;
       12 12 14 19 26 58 60 55;
       14 13 16 24 40 57 69 56;
       14 17 22 29 51 87 80 62;
       18 22 37 56 68 109 103 77;
       24 35 55 64 81 104 113 92;
       49 64 78 87 103 121 120 101;
       72 92 95 98 112 100 103 99];

B1=zeros(8,8);
B2=255.*ones(8,8);
B3= 128.*[1 1 1 1 0 0 0 0; 0 0 0 0 1 1 1 1; 1 1 1 1 1 1 1 1; 0 0 0 0 0 0 0 0; ...
     0 0 0 0 0 0 0 0; 0 1 0 2 0 2 0 1; 0 0 2 2 0 0 1 1; 1 1 0 1 1 0 1 1];

dctB1 = round(dct2(B1)./matrizQ);
idctB1 = round(idct2(B1.*matrizQ));
dctB2 = round(dct2(B2)./matrizQ);
idctB2 = round(idct2(dctB2.*matrizQ));
dctB3 = round(dct2(B3)./matrizQ);
idctB3 = round(idct2(dctB3.*matrizQ));
dctB4 = round(dct2(B3)./(matrizQ.*2));
idctB4 = round(idct2(dctB4.*(matrizQ.*2)));

if(checkMatrix(dctB1,dctQ(B1,1))==1 || checkMatrix(idctB1,idctQ(dctQ(B1,1),1))==1)
     fprintf('\nERROR en TEST dctQ/idctQ #1');
     err = 1; 
else
     fprintf('\nTEST dctQ/idctQ #1 CORRECTO');
end

if(checkMatrix(dctB2,dctQ(B2,1))==1 || checkMatrix(idctB2,idctQ(dctQ(B2,1),1))==1)
     fprintf('\nERROR en TEST dctQ/idctQ #2');
     err = 1; 
else
     fprintf('\nTEST dctQ/idctQ #2 CORRECTO');
end

if(checkMatrix(dctB3,dctQ(B3,1))==1 || checkMatrix(idctB3,idctQ(dctQ(B3,1),1))==1)
     fprintf('\nERROR en TEST dctQ/idctQ #3');
     err = 1; 
else
     fprintf('\nTEST dctQ/idctQ #3 CORRECTO');
end

if(checkMatrix(dctB4,dctQ(B3,2))==1 || checkMatrix(idctB4,idctQ(dctQ(B3,2),2))==1)
     fprintf('\nERROR en TEST dctQ/idctQ #4');
     err = 1; 
else
     fprintf('\nTEST dctQ/idctQ #4 CORRECTO');
end

mm = [B1,B1;B2,B3];
dctMM = [dctB1,dctB1;dctB2,dctB3];
idctMM = [idctB1,idctB1;idctB2,idctB3];

if(checkMatrix(dctMM,dctQ(mm,1))==1 || checkMatrix(idctMM,idctQ(dctQ(mm,1),1))==1)
     fprintf('\nERROR en TEST dctQ/idctQ #5');
     err = 1; 
else
     fprintf('\nTEST dctQ/idctQ #5 CORRECTO');
end