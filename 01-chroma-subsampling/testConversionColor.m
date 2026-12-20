function [err] = testConversionColor(nombreDatos, testName)


disp(sprintf('Ejecutando %s', testName));
load(nombreDatos);
[Y Cb Cr] = RGB2YCbCr(imagen);
dY = double(Y)-double(Y_correcto);
dCb = double(Cb)-double(Cb_correcto);
dCr = double(Cr)-double(Cr_correcto);

err = 0;
if(sum(sum(abs(dY)))~=0) 
    disp(sprintf('\t%s: RGB2YCbCr::Fallo en conversion canal Y',testName));
    err = 1;
end

if(sum(sum(abs(dCb)))~=0) 
    disp(sprintf('\t%s: RGB2YCbCr::Fallo en conversion canal Cb',testName));
    err = 1;
end

if(sum(sum(abs(dCr)))~=0) 
    disp(sprintf('\t%s: RGB2YCbCr::Fallo en conversion canal Cr',testName));
    err = 1;
end

if(err==1)
    disp(sprintf('\t%s: conversion RGB2YCbCr incorrecto',testName));
    return;
else
    disp(sprintf('\t%s: conversion RGB2YCbCr correcto',testName));
end


err = 0;
reconstruccion = YCbCr2RGB(Y,Cb,Cr);
dRec = double(reconstruccionCorrecta)-double(reconstruccion);

if(sum(sum(sum(abs(dRec))))~=0) 
    disp(sprintf('\t%s: YCbCr2RGB::Fallo en conversion',testName));
    err = 1;
end

if(err==1)
    disp(sprintf('\t%s : conversion YCbCr2RGB incorrecto',testName));
    return;
else
    disp(sprintf('\t%s : conversion YCbCr2RGB correcto',testName));
end