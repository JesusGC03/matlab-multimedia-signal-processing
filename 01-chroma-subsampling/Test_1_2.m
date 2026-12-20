% Descripción:
%   - Conversión de formato RGB a YCbCr (UIT-R BT.601).
%   - Visualización comparativa de los canales RGB (R, G, B) y los canales
%     YCbCr (Y, Cb, Cr) para 'barrasRGB.bmp' y 'PeppersRGB.bmp'.

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

imagenes = {'barrasRGB.bmp', 'PeppersRGB.bmp'};

fprintf('--- Test 1.2: Conversión a Formato YCbCr (Rangos y Estadísticas) ---\n');

for k = 1:length(imagenes)
    nombreImg = imagenes{k};
    if ~exist(nombreImg, 'file')
        nombreImg = [upper(nombreImg(1)) nombreImg(2:end)];
    end
    
    img = imread(nombreImg);
    [Y, Cb, Cr] = RGB2YCbCr(img);
    
    fprintf('  %s:\n', nombreImg);
    fprintf('    Plano Y:  rango [%d, %d], media = %.2f\n', min(Y(:)), max(Y(:)), mean(double(Y(:))));
    fprintf('    Plano Cb: rango [%d, %d], media = %.2f\n', min(Cb(:)), max(Cb(:)), mean(double(Cb(:))));
    fprintf('    Plano Cr: rango [%d, %d], media = %.2f\n', min(Cr(:)), max(Cr(:)), mean(double(Cr(:))));
    
    figure('Name', ['Test 1.2: ' nombreImg], 'NumberTitle', 'off');
    subplot(1, 4, 1); imshow(img); title('Original RGB');
    subplot(1, 4, 2); imshow(Y);   title('Luminancia (Y)');
    subplot(1, 4, 3); imshow(Cb);  title('Crominancia (Cb)');
    subplot(1, 4, 4); imshow(Cr);  title('Crominancia (Cr)');
    drawnow;
end
fprintf('\n');
