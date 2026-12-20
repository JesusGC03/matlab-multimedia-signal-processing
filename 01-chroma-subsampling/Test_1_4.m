% Descripción:
%   - Lectura de 'barrasRGB.bmp'.
%   - Conversión a estructura YCbCr 4:2:0.
%   - Reconstrucción a formato YCbCr 4:4:4 y finalmente a RGB.
%   - Medición del Error Cuadrático Medio (MSE) de reconstrucción.

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

nombreImg = 'barrasRGB.bmp';
if ~exist(nombreImg, 'file')
    nombreImg = 'BarrasRGB.bmp';
end

imgRGB = imread(nombreImg);
[alto, ancho, ~] = size(imgRGB);

% 1. RGB -> YCbCr 4:4:4
[Y_orig, Cb_orig, Cr_orig] = RGB2YCbCr(imgRGB);

% 2. 4:4:4 -> 4:2:0
YCbCr420 = conv444to420({Y_orig, Cb_orig, Cr_orig});

% 3. 4:2:0 -> 4:4:4
YCbCr444_rec = conv420to444(YCbCr420);
Y_rec  = YCbCr444_rec{1};
Cb_rec = YCbCr444_rec{2};
Cr_rec = YCbCr444_rec{3};

% 4. 4:4:4 -> RGB
imgReconst = YCbCr2RGB(Y_rec, Cb_rec, Cr_rec);

% Cálculo de errores MSE
numPixels = alto * ancho;
MSE_Y  = sum(sum((double(Y_orig)  - double(Y_rec)).^2))  / numPixels;
MSE_Cb = sum(sum((double(Cb_orig) - double(Cb_rec)).^2)) / numPixels;
MSE_Cr = sum(sum((double(Cr_orig) - double(Cr_rec)).^2)) / numPixels;

diffRGB = double(imgRGB) - double(imgReconst);
MSE_RGB = mean(diffRGB(:).^2);

% Salida clara por pantalla
fprintf('--- Test 1.4: Muestreo 4:2:0 y Reconstrucción 4:4:4 (%s) ---\n', nombreImg);
fprintf('  Dimensiones en las etapas:\n');
fprintf('    Original RGB:     %dx%dx%d px\n', alto, ancho, 3);
fprintf('    Planos 4:4:4:     Y: [%dx%d],  Cb: [%dx%d],  Cr: [%dx%d]\n', ...
    size(Y_orig,1), size(Y_orig,2), size(Cb_orig,1), size(Cb_orig,2), size(Cr_orig,1), size(Cr_orig,2));
fprintf('    Planos 4:2:0:     Y: [%dx%d],  Cb: [%dx%d],  Cr: [%dx%d] (ahorro 50%%)\n', ...
    size(YCbCr420{1},1), size(YCbCr420{1},2), size(YCbCr420{2},1), size(YCbCr420{2},2), size(YCbCr420{3},1), size(YCbCr420{3},2));
fprintf('    Reconstruido 444: Y: [%dx%d],  Cb: [%dx%d],  Cr: [%dx%d]\n', ...
    size(Y_rec,1), size(Y_rec,2), size(Cb_rec,1), size(Cb_rec,2), size(Cr_rec,1), size(Cr_rec,2));

fprintf('  Errores cuadráticos medios (MSE):\n');
fprintf('    Planos 4:4:4: MSE Y = %.4f (intacto) | MSE Cb = %.4f | MSE Cr = %.4f\n', MSE_Y, MSE_Cb, MSE_Cr);
fprintf('    Salida RGB:   MSE Global = %.4f (concentrado en bordes verticales)\n\n', MSE_RGB);

% Visualización de etapas
figure('Name', 'Test 1.4: Etapas 4:4:4 -> 4:2:0 -> 4:4:4', 'NumberTitle', 'off');
subplot(3, 3, 1); imshow(Y_orig);  title('Y (4:4:4 orig)');
subplot(3, 3, 2); imshow(Cb_orig); title('Cb (4:4:4 orig)');
subplot(3, 3, 3); imshow(Cr_orig); title('Cr (4:4:4 orig)');
subplot(3, 3, 4); imshow(YCbCr420{1}); title('Y (4:2:0)');
subplot(3, 3, 5); imshow(YCbCr420{2}); title('Cb (4:2:0)');
subplot(3, 3, 6); imshow(YCbCr420{3}); title('Cr (4:2:0)');
subplot(3, 3, 7); imshow(Y_rec);  title('Y (4:4:4 rec)');
subplot(3, 3, 8); imshow(Cb_rec); title('Cb (4:4:4 rec)');
subplot(3, 3, 9); imshow(Cr_rec); title('Cr (4:4:4 rec)');

figure('Name', 'Test 1.4: Original vs Reconstruida', 'NumberTitle', 'off');
subplot(1, 3, 1); imshow(imgRGB); title('Original RGB');
subplot(1, 3, 2); imshow(imgReconst); title(sprintf('Reconstruida (MSE=%.2f)', MSE_RGB));
subplot(1, 3, 3); imshow(uint8(abs(diffRGB) * 50)); title('Error x50');
drawnow;
