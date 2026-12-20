% Descripción:
%   - Lectura de la secuencia 'Bus_352x288x420x20.yuv' (20 cuadros CIF) con readYUV420.
%   - Conversión de formato YUV 4:2:0 a RGB mediante secYUV2RGB.
%   - Escritura a disco en formato RAW-RGB ('Bus_352x288x20.rgb') con writeRGB.
%   - Análisis de tamaños en disco y evaluación de ventajas/inconvenientes de cada formato.

clear; close all; clc;

fprintf('--- Test 2.3: Lectura YUV 4:2:0, Conversión a RGB y Escritura RAW-RGB ---\n');

nombreYUV = 'Bus_352x288x420x20.yuv';
if ~exist(nombreYUV, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreYUV), 'file')
    nombreYUV = fullfile('VIDEOS E IMAGENES', nombreYUV);
end

ancho = 352;
alto  = 288;
numFramesLectura = 0; % Leer toda la secuencia disponible

% 1. Lectura de la secuencia YUV 4:2:0
fprintf('  Leyendo secuencia YUV 4:2:0 (%s)...\n', nombreYUV);
[secuenciaYUV, totalFrames] = readYUV420(nombreYUV, ancho, alto, numFramesLectura);
fprintf('  -> Cuadros leídos: %d | Resolución CIF: %dx%d px\n\n', totalFrames, ancho, alto);

% 2. Conversión a formato RGB
fprintf('  Convirtiendo a formato RGB (secYUV2RGB)...\n');
secuenciaRGB = secYUV2RGB(secuenciaYUV);

% 3. Escritura a disco en formato RAW-RGB
nombreRGB = 'Bus_352x288x20.rgb';
fprintf('  Escribiendo a disco en formato RAW-RGB (%s)...\n', nombreRGB);
writeRGB(nombreRGB, secuenciaRGB, totalFrames);
fprintf('  -> Escritura finalizada con éxito.\n\n');

% 4. Análisis de tamaños en disco
infoYUV = dir(nombreYUV);
infoRGB = dir(nombreRGB);
bytesDiscoYUV = infoYUV.bytes;
bytesDiscoRGB = infoRGB.bytes;

bytesTeoricosYUV = ancho * alto * 1.5 * totalFrames;
bytesTeoricosRGB = ancho * alto * 3.0 * totalFrames;

fprintf('  Comparativa de almacenamiento (%d cuadros %dx%d):\n', totalFrames, ancho, alto);
fprintf('    RAW-YUV 4:2:0: Teórico = %d B | Disco = %d B (%.2f MB) -> 1.5 B/px\n', ...
    bytesTeoricosYUV, bytesDiscoYUV, bytesDiscoYUV / (1024^2));
fprintf('    RAW-RGB:       Teórico = %d B | Disco = %d B (%.2f MB) -> 3.0 B/px\n', ...
    bytesTeoricosRGB, bytesDiscoRGB, bytesDiscoRGB / (1024^2));
fprintf('    Relación: RGB ocupa %.2fx de YUV 4:2:0 (Ahorro del 50.00%% en YUV)\n\n', ...
    bytesDiscoRGB / bytesDiscoYUV);

% 5. Visualización
figure('Name', 'Test 2.3: Reconstrucción RGB de Bus', 'NumberTitle', 'off');
subplot(1, 2, 1);
imshow(secuenciaYUV{1}{1});
title(sprintf('Luminancia Y [Cuadro 1] (%dx%d, 101.38 KB)', ancho, alto));

subplot(1, 2, 2);
imshow(secuenciaRGB{1});
title(sprintf('Reconstrucción RGB [Cuadro 1] (%dx%d, 304.13 KB)', ancho, alto));
drawnow;
