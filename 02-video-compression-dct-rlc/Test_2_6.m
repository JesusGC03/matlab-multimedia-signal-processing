% Descripción:
%   - Lectura de la secuencia 'Bus_352x288x420x20.yuv' (20 cuadros CIF).
%   - Codificación y decodificación básica en lazo cerrado (codificacionBasica / decodificacionBasica).
%   - Evaluación para factores de cuantificación Q = [1, 1.5, 2, 4, 8].
%   - Medición de la evolución temporal del PSNR y comprobación de ausencia de drift.

clear; close all; clc;

fprintf('--- Test 2.6: Codificación y Decodificación Híbrida en Lazo Cerrado ---\n');

nombreYUV = 'Bus_352x288x420x20.yuv';
if ~exist(nombreYUV, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreYUV), 'file')
    nombreYUV = fullfile('VIDEOS E IMAGENES', nombreYUV);
end

ancho = 352;
alto  = 288;
numFrames = 0; % Todos los cuadros disponibles (20)

fprintf('  Leyendo secuencia original (%s)...\n', nombreYUV);
[secuenciaOrigYUV, totalFrames] = readYUV420(nombreYUV, ancho, alto, numFrames);
secuenciaOrigRGB = secYUV2RGB(secuenciaOrigYUV);

factoresQ = [1, 1.5, 2, 4, 8];
numFactores = length(factoresQ);

psnrTemporal = zeros(totalFrames, numFactores);
psnrMedio    = zeros(numFactores, 1);
secuenciasDecodificadasRGB = cell(numFactores, 1);

fprintf('  Ejecutando codificación y decodificación híbrida:\n');
for i = 1:numFactores
    fQ = factoresQ(i);
    fprintf('    Procesando Factor Q = %.1f...', fQ);

    % Codificación híbrida en lazo cerrado
    secCod = codificacionBasica(secuenciaOrigYUV, fQ);

    % Decodificación básica
    secDecYUV = decodificacionBasica(secCod, fQ);
    secDecRGB = secYUV2RGB(secDecYUV);
    secuenciasDecodificadasRGB{i} = secDecRGB;

    % Cálculo de PSNR cuadro a cuadro
    for k = 1:totalFrames
        diffRGB = double(secuenciaOrigRGB{k}) - double(secDecRGB{k});
        mseFrame = mean(diffRGB(:).^2);
        psnrTemporal(k, i) = 10 * log10((255^2) / max(mseFrame, 1e-10));
    end

    psnrMedio(i) = mean(psnrTemporal(:, i));
    fprintf(' Hecho -> PSNR medio = %.2f dB\n', psnrMedio(i));
end

fprintf('\n  Resumen de calidad media:\n');
for i = 1:numFactores
    fprintf('    Factor Q = %3.1f -> PSNR Medio = %5.2f dB\n', factoresQ(i), psnrMedio(i));
end
fprintf('\n');

% Mosaico visual para el cuadro 10
frameIdx = 10;
figure('Name', sprintf('Test 2.6: Reconstrucción Cuadro %d', frameIdx), 'NumberTitle', 'off');
subplot(2, 3, 1); imshow(secuenciaOrigRGB{frameIdx}); title(sprintf('Original (Cuadro %d)', frameIdx));
for i = 1:numFactores
    subplot(2, 3, i + 1);
    imshow(secuenciasDecodificadasRGB{i}{frameIdx});
    title(sprintf('Q = %.1f (PSNR: %.2f dB)', factoresQ(i), psnrTemporal(frameIdx, i)));
end
drawnow;
