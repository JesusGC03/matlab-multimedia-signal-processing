% Descripción:
%   - Conversión de 'PeppersRGB.bmp' a YCbCr y reconstrucción a RGB.
%   - Comparación objetiva: diferencias absolutas píxel a píxel y MSE.
%   - Cálculo de la energía canal a canal y total de la imagen original y
%     reconstruida mediante: ima_energy = sum(sum(ima.*ima));
%   - Justificación teórica del efecto de cuantificación y redondeo a 8 bits.

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

nombreImg = 'PeppersRGB.bmp';
if ~exist(nombreImg, 'file')
    nombreImg = 'peppersRGB.bmp';
end

imgOriginal = imread(nombreImg);

% 1. Conversión a YCbCr y reconstrucción
[Y, Cb, Cr] = RGB2YCbCr(imgOriginal);
imgReconst = YCbCr2RGB(Y, Cb, Cr);

% 2. Cálculo de energía canal a canal y total
R_orig = double(imgOriginal(:, :, 1));
G_orig = double(imgOriginal(:, :, 2));
B_orig = double(imgOriginal(:, :, 3));

R_rec = double(imgReconst(:, :, 1));
G_rec = double(imgReconst(:, :, 2));
B_rec = double(imgReconst(:, :, 3));

E_R_orig = sum(sum(R_orig.^2));
E_G_orig = sum(sum(G_orig.^2));
E_B_orig = sum(sum(B_orig.^2));
E_total_orig = E_R_orig + E_G_orig + E_B_orig;

E_R_rec = sum(sum(R_rec.^2));
E_G_rec = sum(sum(G_rec.^2));
E_B_rec = sum(sum(B_rec.^2));
E_total_rec = E_R_rec + E_G_rec + E_B_rec;

% 3. Error Cuadrático Medio (MSE)
diff_R = abs(R_orig - R_rec);
diff_G = abs(G_orig - G_rec);
diff_B = abs(B_orig - B_rec);
numPixels = size(imgOriginal, 1) * size(imgOriginal, 2);

MSE_R = sum(sum(diff_R.^2)) / numPixels;
MSE_G = sum(sum(diff_G.^2)) / numPixels;
MSE_B = sum(sum(diff_B.^2)) / numPixels;
MSE_global = (MSE_R + MSE_G + MSE_B) / 3.0;

% Salida clara y detallada por pantalla
fprintf('--- Test 1.3: Reconstrucción y Balance de Energía (%s) ---\n', nombreImg);
fprintf('  Balance de Energía:\n');
fprintf('    Canal Rojo:   Orig = %.4e | Rec = %.4e | Dif = %.4e\n', E_R_orig, E_R_rec, abs(E_R_orig - E_R_rec));
fprintf('    Canal Verde:  Orig = %.4e | Rec = %.4e | Dif = %.4e\n', E_G_orig, E_G_rec, abs(E_G_orig - E_G_rec));
fprintf('    Canal Azul:   Orig = %.4e | Rec = %.4e | Dif = %.4e\n', E_B_orig, E_B_rec, abs(E_B_orig - E_B_rec));
fprintf('    Total Global: Orig = %.4e | Rec = %.4e | Dif = %.4e (%.4f%%)\n', ...
    E_total_orig, E_total_rec, abs(E_total_orig - E_total_rec), ...
    100 * abs(E_total_orig - E_total_rec) / E_total_orig);

fprintf('  Error Cuadrático Medio (MSE):\n');
fprintf('    MSE R: %.4f | MSE G: %.4f | MSE B: %.4f -> MSE Global = %.4f\n\n', ...
    MSE_R, MSE_G, MSE_B, MSE_global);

% 4. Visualización
figure('Name', 'Test 1.3 - Reconstrucción RGB', 'NumberTitle', 'off');
subplot(1, 3, 1); imshow(imgOriginal); title('Original RGB');
subplot(1, 3, 2); imshow(imgReconst);  title('Reconstruida RGB');
subplot(1, 3, 3);
diffMap = uint8(cat(3, diff_R * 50, diff_G * 50, diff_B * 50));
imshow(diffMap);
title('Diferencia x50');
drawnow;
