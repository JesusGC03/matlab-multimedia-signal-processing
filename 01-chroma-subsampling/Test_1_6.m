% Descripción:
%   - Lectura de 'PeppersRGB.bmp'.
%   - Conversión a estructura YCbCr 4:2:0 y reconstrucción a RGB comparando
%     tres métodos de interpolación en imresize:
%     1) 'nearest'
%     2) 'bilinear'
%     3) 'bicubic'

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

nombreImg = 'PeppersRGB.bmp';
if ~exist(nombreImg, 'file')
    nombreImg = 'peppersRGB.bmp';
end

img = imread(nombreImg);
[Y, Cb, Cr] = RGB2YCbCr(img);

metodos = {'nearest', 'bilinear', 'bicubic'};
nombres = {'Vecino más próximo (nearest)', 'Bilineal (bilinear)', 'Bicúbica (bicubic)'};
recs = cell(1, 3);
mses = zeros(1, 3);

fprintf('--- Test 1.6: Métodos de Interpolación en Estructura 4:2:0 (%s) ---\n', nombreImg);

for m = 1:3
    met = metodos{m};
    c420 = conv444to420({Y, Cb, Cr}, met);
    c444 = conv420to444(c420, met);
    recs{m} = YCbCr2RGB(c444{1}, c444{2}, c444{3});
    mses(m) = mean((double(img(:)) - double(recs{m}(:))).^2);
    
    if m == 1
        fprintf('  %-32s -> MSE = %7.4f (referencia)\n', nombres{m}, mses(m));
    else
        mejora = 100 * (mses(1) - mses(m)) / mses(1);
        fprintf('  %-32s -> MSE = %7.4f (reducción del %.1f%% de error)\n', ...
            nombres{m}, mses(m), mejora);
    end
end
fprintf('\n');

figure('Name', 'Test 1.6: Métodos de interpolación', 'NumberTitle', 'off');
subplot(1, 3, 1); imshow(recs{1}); title(sprintf('nearest (MSE=%.2f)', mses(1)));
subplot(1, 3, 2); imshow(recs{2}); title(sprintf('bilinear (MSE=%.2f)', mses(2)));
subplot(1, 3, 3); imshow(recs{3}); title(sprintf('bicubic (MSE=%.2f)', mses(3)));
drawnow;
