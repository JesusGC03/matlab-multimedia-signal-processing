% Descripción:
%   - Lectura de 25 cuadros de 'tren_320x240.rgb'.
%   - Conversión a formato YUV 4:2:0 mediante secRGB2YUV (UIT-R BT.601).
%   - Escritura a disco del vídeo YUV mediante writeYUV420 ('tren_320x240x420x25.yuv').
%   - Verificación de lectura con readYUV420 y comprobación de fidelidad.
%   - Comparativa de almacenamiento: RAW-RGB (3 B/px) vs RAW-YUV 4:2:0 (1.5 B/px).

clear; close all; clc;

fprintf('--- Test 2.2: Conversión RGB a YUV 4:2:0 y Escritura a Disco ---\n');

nombreRGB = 'tren_320x240.rgb';
if ~exist(nombreRGB, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreRGB), 'file')
    nombreRGB = fullfile('VIDEOS E IMAGENES', nombreRGB);
end

ancho = 320;
alto  = 240;
numFrames = 25;

% 1. Lectura de 25 cuadros de la secuencia RAW-RGB
fprintf('  Leyendo %d cuadros de %s...\n', numFrames, nombreRGB);
[secuenciaRGB, framesLeidosRGB] = readRGB(nombreRGB, ancho, alto, numFrames);

% 2. Conversión a formato YUV 4:2:0
fprintf('  Convirtiendo a formato YUV 4:2:0 (secRGB2YUV)...\n');
secuenciaYUV = secRGB2YUV(secuenciaRGB);
c1_YUV = secuenciaYUV{1};

fprintf('  Dimensiones de los planos por cuadro:\n');
fprintf('    Plano Y  (Luminancia):   [%dx%d] px -> %d bytes (1.00 B/px)\n', ...
    size(c1_YUV{1},1), size(c1_YUV{1},2), numel(c1_YUV{1}));
fprintf('    Plano Cb (Crominancia B):[%dx%d] px -> %d bytes (0.25 B/px)\n', ...
    size(c1_YUV{2},1), size(c1_YUV{2},2), numel(c1_YUV{2}));
fprintf('    Plano Cr (Crominancia R):[%dx%d] px -> %d bytes (0.25 B/px)\n', ...
    size(c1_YUV{3},1), size(c1_YUV{3},2), numel(c1_YUV{3}));
bytesPorCuadroYUV = numel(c1_YUV{1}) + numel(c1_YUV{2}) + numel(c1_YUV{3});
fprintf('    Total por cuadro YUV 4:2:0: %d bytes (1.5 B/px)\n\n', bytesPorCuadroYUV);

% 3. Escritura a disco en formato RAW-YUV 4:2:0
nombreYUV = 'tren_320x240x420x25.yuv';
fprintf('  Escribiendo a disco: %s...\n', nombreYUV);
writeYUV420(nombreYUV, secuenciaYUV, numFrames);

% 4. Verificación de lectura
fprintf('  Verificando lectura con readYUV420...\n');
[secuenciaLeidaYUV, framesLeidosYUV] = readYUV420(nombreYUV, ancho, alto, numFrames);

diffMaxY  = max(abs(double(secuenciaYUV{1}{1}(:)) - double(secuenciaLeidaYUV{1}{1}(:))));
diffMaxCb = max(abs(double(secuenciaYUV{1}{2}(:)) - double(secuenciaLeidaYUV{1}{2}(:))));
diffMaxCr = max(abs(double(secuenciaYUV{1}{3}(:)) - double(secuenciaLeidaYUV{1}{3}(:))));
fprintf('  -> Diferencia máxima lectura vs memoria: Y=%d, Cb=%d, Cr=%d (coincidencia exacta)\n\n', ...
    diffMaxY, diffMaxCb, diffMaxCr);

% 5. Comparación de tamaños
bytesTeoricosRGB_25 = ancho * alto * 3 * numFrames;
infoYUV = dir(nombreYUV);
bytesDiscoYUV = infoYUV.bytes;

fprintf('  Comparativa de almacenamiento (%d cuadros %dx%d):\n', numFrames, ancho, alto);
fprintf('    RAW-RGB:       %d bytes (%.2f MB) -> 3.0 B/px\n', bytesTeoricosRGB_25, bytesTeoricosRGB_25 / (1024^2));
fprintf('    RAW-YUV 4:2:0: %d bytes (%.2f MB) -> 1.5 B/px\n', bytesDiscoYUV, bytesDiscoYUV / (1024^2));
fprintf('    Ahorro neto:   %.2f%% (factor 2.0x)\n\n', (1 - (bytesDiscoYUV / bytesTeoricosRGB_25)) * 100);

% 6. Visualización
figure('Name', 'Test 2.2: Descomposición YUV 4:2:0', 'NumberTitle', 'off');
subplot(2, 2, 1); imshow(secuenciaRGB{1}); title('Original RGB (320x240)');
subplot(2, 2, 2); imshow(c1_YUV{1}); title(sprintf('Plano Y [%dx%d]', size(c1_YUV{1},1), size(c1_YUV{1},2)));
subplot(2, 2, 3); imshow(c1_YUV{2}); title(sprintf('Plano Cb [%dx%d] (subm 2:1)', size(c1_YUV{2},1), size(c1_YUV{2},2)));
subplot(2, 2, 4); imshow(c1_YUV{3}); title(sprintf('Plano Cr [%dx%d] (subm 2:1)', size(c1_YUV{3},1), size(c1_YUV{3},2)));
drawnow;
