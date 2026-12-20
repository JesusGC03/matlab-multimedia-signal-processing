clear variables;
close all;

fprintf('\n----------------------------------------\nTEST DE CONVERSION DE MUESTREO\n----------------------------------------\n');

fprintf ('Ejecutando TEST 1 (conversion 444to422 and 444to420)\n');
load datosMuestreo;
err = 0;
imagen = imread('BaboonRGB.bmp');
[Y_test Cb_test Cr_test] = RGB2YCbCr(imagen);
[im422_t] = conv444to422({Y_test, Cb_test, Cr_test});
if(checkMatrix(im422_c{1}, im422_t{1})...
   || checkMatrix(im422_c{2}, im422_t{2})...
   || checkMatrix(im422_c{3}, im422_t{3}))

    fprintf('\nERROR en conversion con "conv444to422"');
    err = 1;
else
    fprintf('\nConversion con "conv444to422" correcta');
end
        
[im420_t] = conv444to420({Y_test, Cb_test, Cr_test});
if(checkMatrix(im420_c{1}, im420_t{1})...
   || checkMatrix(im420_c{2}, im420_t{2})...
   || checkMatrix(im420_c{3}, im420_t{3}))

    fprintf('\nERROR en conversion con "conv444to420"');
    err = 1;
else
    fprintf('\nConversion con "conv444to420" correcta');
end

if(err == 1) 
    fprintf('\nTEST CONVERSION DE MUESTREO NO SUPERADO\n');
else
    fprintf('\nTEST CONVERSION DE MUESTREO CORRECTO\n');
end

fprintf ('Ejecutando TEST 1 (conversion 422to444 and 420to444)\n');
[y444_1_t] = conv422to444(im422_t);
if(checkMatrix(y444_1_t{1}, y444_1_c{1})...
   || checkMatrix(y444_1_t{2}, y444_1_c{2})...
   || checkMatrix(y444_1_t{3}, y444_1_c{3}))

    fprintf('\nERROR en conversion con "conv422to444"');
    err = 1;
else
    fprintf('\nConversion con "conv422to444" correcta');
end

[y444_2_t] = conv420to444(im420_t);
if(checkMatrix(y444_2_t{1}, y444_2_c{1})...
   || checkMatrix(y444_2_t{2}, y444_2_c{2})...
   || checkMatrix(y444_2_t{3}, y444_2_c{3}))

    fprintf('\nERROR en conversion con "conv420to444"');
    err = 1;
else
    fprintf('\nConversion con "conv420to444" correcta');
end

if(err == 1) 
    fprintf('\nTEST CONVERSION DE MUESTREO NO SUPERADO\n');
else
    fprintf('\nTEST CONVERSION DE MUESTREO CORRECTO\n');
end
