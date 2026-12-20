% Descripción:
%   - Lectura de 'LenaRGB.bmp'.
%   - Conversión directa a YCbCr 4:2:0 mediante RGBtoYCbCr420.
%   - Reconstrucción directa a RGB mediante YCbCr420toRGB.
%   - Visualización de imagen original, reconstruida y mapa de diferencias.

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

nombreImg = 'LenaRGB.bmp';
if ~exist(nombreImg, 'file')
    nombreImg = 'lenaRGB.bmp';
end

imgRGB = imread(nombreImg);
[alto, ancho, ~] = size(imgRGB);

im420 = RGBtoYCbCr420(imgRGB);
imgRec = YCbCr420toRGB(im420);

diffRGB = double(imgRGB) - double(imgRec);
MSE_R = mean(diffRGB(:,:,1).^2, 'all');
MSE_G = mean(diffRGB(:,:,2).^2, 'all');
MSE_B = mean(diffRGB(:,:,3).^2, 'all');
MSE_global = (MSE_R + MSE_G + MSE_B) / 3.0;

fprintf('--- Test 1.7: Pipeline Directo RGB <-> 4:2:0 (%s) ---\n', nombreImg);
fprintf('  Dimensiones:\n');
fprintf('    Original:       %dx%dx%d px\n', alto, ancho, 3);
fprintf('    Estructura 420: Y: [%dx%d], Cb: [%dx%d], Cr: [%dx%d]\n', ...
    size(im420{1},1), size(im420{1},2), size(im420{2},1), size(im420{2},2), size(im420{3},1), size(im420{3},2));
fprintf('  Error Cuadrático Medio:\n');
fprintf('    MSE R: %.4f | MSE G: %.4f | MSE B: %.4f -> MSE Global = %.4f\n\n', ...
    MSE_R, MSE_G, MSE_B, MSE_global);

figure('Name', 'Test 1.7: Conversión directa 4:2:0', 'NumberTitle', 'off');
subplot(1, 3, 1); imshow(imgRGB); title('Original RGB');
subplot(1, 3, 2); imshow(imgRec);  title(sprintf('Reconstruida (MSE=%.2f)', MSE_global));
subplot(1, 3, 3); imshow(uint8(abs(diffRGB) * 50)); title('Error x50');
drawnow;
