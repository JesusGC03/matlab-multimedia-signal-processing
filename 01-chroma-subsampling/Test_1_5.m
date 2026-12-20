% Descripción:
%   - Conversión y reconstrucción de 'barrasRGB.bmp' y 'PeppersRGB.bmp'
%     en formatos YCbCr 4:2:2 y YCbCr 4:2:0.
%   - Medición comparativa del Error Cuadrático Medio (MSE) por canal y global.

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

listaImagenes = {'barrasRGB.bmp', 'PeppersRGB.bmp'};

fprintf('--- Test 1.5: Comparativa de Reconstrucción (4:2:2 vs 4:2:0) ---\n');

for i = 1:length(listaImagenes)
    nombre = listaImagenes{i};
    if ~exist(nombre, 'file')
        nombre = [upper(nombre(1)) nombre(2:end)];
    end
    
    imgRGB = imread(nombre);
    [Y, Cb, Cr] = RGB2YCbCr(imgRGB);
    
    % Caso 4:2:2
    im422 = conv444to422({Y, Cb, Cr});
    rec444_422 = conv422to444(im422);
    rec422 = YCbCr2RGB(rec444_422{1}, rec444_422{2}, rec444_422{3});
    MSE_422 = mean((double(imgRGB(:)) - double(rec422(:))).^2);
    
    % Caso 4:2:0
    im420 = conv444to420({Y, Cb, Cr});
    rec444_420 = conv420to444(im420);
    rec420 = YCbCr2RGB(rec444_420{1}, rec444_420{2}, rec444_420{3});
    MSE_420 = mean((double(imgRGB(:)) - double(rec420(:))).^2);
    
    fprintf('  %-14s -> MSE (4:2:2): %7.4f  |  MSE (4:2:0): %7.4f\n', ...
        nombre, MSE_422, MSE_420);
    
    figure('Name', ['Test 1.5: ' nombre], 'NumberTitle', 'off');
    subplot(1, 3, 1); imshow(imgRGB); title('Original RGB');
    subplot(1, 3, 2); imshow(rec422); title(sprintf('4:2:2 (MSE=%.2f)', MSE_422));
    subplot(1, 3, 3); imshow(rec420); title(sprintf('4:2:0 (MSE=%.2f)', MSE_420));
    drawnow;
end
fprintf('\n');
