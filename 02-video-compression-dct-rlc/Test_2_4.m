% Descripción:
%   - Lectura de 2 cuadros de 'Bus_352x288x420x20.yuv'.
%   - Cálculo de la imagen diferencia por plano {Y, Cb, Cr} mediante diferenciaIm.
%   - Visualización de diferencias sumando 128 (gris medio) para ver el signo.
%   - Reconstrucción de la imagen original con reconstruyeIm y verificación de error 0.

clear; close all; clc;

fprintf('--- Test 2.4: Imágenes Diferencia y Reconstrucción Exacta ---\n');

nombreYUV = 'Bus_352x288x420x20.yuv';
if ~exist(nombreYUV, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreYUV), 'file')
    nombreYUV = fullfile('VIDEOS E IMAGENES', nombreYUV);
end

ancho = 352;
alto  = 288;
numFrames = 2;

% 1. Lectura de 2 cuadros
fprintf('  Leyendo 2 cuadros de %s...\n', nombreYUV);
[secuencia, ~] = readYUV420(nombreYUV, ancho, alto, numFrames);

cuadroPred = secuencia{1}; % Predicción temporal (t-1)
cuadroRef  = secuencia{2}; % Referencia a codificar (t)

% 2. Cálculo de diferencias plano a plano
fprintf('  Calculando diferencias plano a plano (diferenciaIm)...\n');
diffIm = diferenciaIm(cuadroRef, cuadroPred);

diffY  = diffIm{1};
diffCb = diffIm{2};
diffCr = diffIm{3};

fprintf('  Estadísticas de la señal diferencia (referencia - predicción):\n');
fprintf('    Plano Y:  Min = %6.1f | Max = %6.1f | Media = %6.2f | Std = %6.2f\n', ...
    min(diffY(:)), max(diffY(:)), mean(diffY(:)), std(diffY(:)));
fprintf('    Plano Cb: Min = %6.1f | Max = %6.1f | Media = %6.2f | Std = %6.2f\n', ...
    min(diffCb(:)), max(diffCb(:)), mean(diffCb(:)), std(diffCb(:)));
fprintf('    Plano Cr: Min = %6.1f | Max = %6.1f | Media = %6.2f | Std = %6.2f\n\n', ...
    min(diffCr(:)), max(diffCr(:)), mean(diffCr(:)), std(diffCr(:)));

% 3. Reconstrucción matemática de la imagen
fprintf('  Reconstruyendo imagen original mediante reconstruyeIm...\n');
cuadroRec = reconstruyeIm(cuadroPred, diffIm);

errY  = max(abs(double(cuadroRef{1}(:)) - double(cuadroRec{1}(:))));
errCb = max(abs(double(cuadroRef{2}(:)) - double(cuadroRec{2}(:))));
errCr = max(abs(double(cuadroRef{3}(:)) - double(cuadroRec{3}(:))));

fprintf('  Error máximo de reconstrucción: Y = %.1e, Cb = %.1e, Cr = %.1e\n', errY, errCb, errCr);
if (errY == 0 && errCb == 0 && errCr == 0)
    fprintf('  -> [OK] Reconstrucción exacta con error numérico 0.\n\n');
end

% 4. Visualización
figure('Name', 'Test 2.4: Señales Diferencia Temporales', 'NumberTitle', 'off');
subplot(2, 3, 1); imshow(uint8(cuadroRef{1}));  title('Referencia Y (Cuadro 2)');
subplot(2, 3, 2); imshow(uint8(cuadroPred{1})); title('Predicción Y (Cuadro 1)');
subplot(2, 3, 3); imshow(uint8(cuadroRec{1}));  title('Reconstruida Y (Pred + Diff)');
subplot(2, 3, 4); imshow(uint8(diffY + 128));   title(sprintf('Diferencia Y (+128) [Std=%.1f]', std(diffY(:))));
subplot(2, 3, 5); imshow(uint8(diffCb + 128));  title(sprintf('Diferencia Cb (+128) [Std=%.1f]', std(diffCb(:))));
subplot(2, 3, 6); imshow(uint8(diffCr + 128));  title(sprintf('Diferencia Cr (+128) [Std=%.1f]', std(diffCr(:))));
drawnow;
