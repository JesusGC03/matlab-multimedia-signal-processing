clear variables;
close all;

disp('TEST DE CONVERSION DE COLOR');
err = 0;
nombreTest= 'TEST 1 (BaboonRGB.bmp)';
if(testConversionColor('datosBaboon',nombreTest)==1)
    fprintf('ERROR en test %s',nombreTest);
    err = 1;
end

nombreTest= 'TEST 2 (barrasRGB.bmp)';
if(testConversionColor('datosBarras',nombreTest)==1)
    fprintf('ERROR en test %s',nombreTest);
    err = 1;
end

nombreTest= 'TEST 3 (LenaRGB.bmp)';
if(testConversionColor('datosLena',nombreTest)==1)
    fprintf('ERROR en test %s',nombreTest);
    err = 1;
end

nombreTest= 'TEST 4 (PeppersRGB.bmp)';
if(testConversionColor('datosPeppers',nombreTest)==1)
    fprintf('ERROR en test %s',nombreTest);
    err = 1;
end


if(err == 1) 
    fprintf('\nTEST CONVERSION COLOR NO SUPERADO\n');
else
    fprintf('\nTEST CONVERSION COLOR CORRECTO\n');
end
