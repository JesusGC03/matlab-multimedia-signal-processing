% Descripción:
%   - Lectura y visualización de la secuencia 'tren_320x240.rgb' mediante readRGB.
%   - Extracción de los 25 primeros cuadros y redimensionado a 160x120 con imresize.
%   - Escritura de la nueva secuencia en formato RAW-RGB ('tren_160x120.rgb') con writeRGB.
%   - Análisis de la relación física entre tamaño en disco, resolución, planos y cuadros.

clear; close all; clc;

fprintf('--- Test 2.1: Manejo de Secuencias RAW-RGB y Redimensionado ---\n');

% 1. Parámetros de la secuencia original
nombreOrig = 'tren_320x240.rgb';
if ~exist(nombreOrig, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreOrig), 'file')
    nombreOrig = fullfile('VIDEOS E IMAGENES', nombreOrig);
end

anchoOrig = 320;
altoOrig  = 240;
numFramesLectura = 0; % 0 para leer toda la secuencia

fprintf('  Leyendo secuencia original (%s)...\n', nombreOrig);
[secuenciaOrig, totalFrames] = readRGB(nombreOrig, anchoOrig, altoOrig, numFramesLectura);
fprintf('  -> Cuadros leídos: %d | Resolución: %dx%d px | Formato: RGB (3 planos)\n\n', ...
    totalFrames, anchoOrig, altoOrig);

% 2. Extracción de los 25 primeros cuadros y redimensionado a 160x120
numFramesSub = 25;
anchoDest = 160;
altoDest  = 120;
secuenciaRedim = cell(numFramesSub, 1);

fprintf('  Redimensionando los primeros %d cuadros a %dx%d px con imresize...\n', ...
    numFramesSub, anchoDest, altoDest);
for k = 1:numFramesSub
    secuenciaRedim{k, 1} = imresize(secuenciaOrig{k}, [altoDest, anchoDest]);
end

% 3. Escritura a disco de la secuencia reducida
nombreDest = 'tren_160x120.rgb';
fprintf('  Escribiendo secuencia reducida (%s)...\n', nombreDest);
writeRGB(nombreDest, secuenciaRedim, numFramesSub);
fprintf('  -> Escritura finalizada con éxito.\n\n');

% 4. Inspección de tamaños en disco
infoOrig = dir(nombreOrig);
infoDest = dir(nombreDest);
bytesDiscoOrig = infoOrig.bytes;
bytesDiscoDest = infoDest.bytes;

bytesTeoricosOrig = anchoOrig * altoOrig * 3 * totalFrames;
bytesTeoricosDest = anchoDest * altoDest * 3 * numFramesSub;

fprintf('  Comparativa de tamaños en disco:\n');
fprintf('    Secuencia original (%dx%d, %d cuadros):\n', anchoOrig, altoOrig, totalFrames);
fprintf('      Teórico: %d bytes (%.2f MB) | Disco: %d bytes (%.2f MB)\n', ...
    bytesTeoricosOrig, bytesTeoricosOrig / (1024^2), bytesDiscoOrig, bytesDiscoOrig / (1024^2));
fprintf('    Secuencia reducida (%dx%d, %d cuadros):\n', anchoDest, altoDest, numFramesSub);
fprintf('      Teórico: %d bytes (%.2f MB) | Disco: %d bytes (%.2f MB)\n', ...
    bytesTeoricosDest, bytesTeoricosDest / (1024^2), bytesDiscoDest, bytesDiscoDest / (1024^2));

factorResolucion = (anchoOrig * altoOrig) / (anchoDest * altoDest);
factorCuadros    = totalFrames / numFramesSub;
factorTotal      = bytesDiscoOrig / bytesDiscoDest;

fprintf('    Factor por resolución: %.1fx | Factor por cuadros: %.1fx | Reducción global: %.1fx\n\n', ...
    factorResolucion, factorCuadros, factorTotal);

% 5. Visualización
figure('Name', 'Test 2.1: Comparativa Secuencias RAW-RGB', 'NumberTitle', 'off');
subplot(1, 2, 1);
imshow(secuenciaOrig{1});
title(sprintf('Original: %dx%d (225 KB/cuadro)', anchoOrig, altoOrig));

subplot(1, 2, 2);
imshow(secuenciaRedim{1});
title(sprintf('Redimensionado: %dx%d (56.25 KB/cuadro)', anchoDest, altoDest));
drawnow;
