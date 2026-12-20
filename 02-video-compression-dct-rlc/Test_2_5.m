% Descripción:
%   - Lectura del primer cuadro de 'Bus_352x288x420x20.yuv'.
%   - Aplicación de DCT 2D y cuantificación (dctQYCbCr) para diferentes
%     valores de factorQ (1, 1.5, 2, 4, 8).
%   - Reconstrucción mediante idctQYCbCr y evaluación visual en RGB.
%   - Medición objetiva de distorsión con MSE y PSNR (dB).

clear; close all; clc;

fprintf('--- Test 2.5: Cuantificación DCT y Efecto Bloque según Factor Q ---\n');

nombreYUV = 'Bus_352x288x420x20.yuv';
if ~exist(nombreYUV, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreYUV), 'file')
    nombreYUV = fullfile('VIDEOS E IMAGENES', nombreYUV);
end

ancho = 352;
alto  = 288;
numFrames = 1;

[secuencia, ~] = readYUV420(nombreYUV, ancho, alto, numFrames);
cuadroOrigYUV = secuencia{1};
cuadroOrigRGB = YCbCr420toRGB(cuadroOrigYUV);

factoresQ = [1, 1.5, 2, 4, 8];
numFactores = length(factoresQ);

mseValores  = zeros(numFactores, 1);
psnrValores = zeros(numFactores, 1);
recsRGB = cell(numFactores, 1);

fprintf('  Resultados de cuantificación y calidad objetiva:\n');
fprintf('  -----------------------------------------------------------------\n');
fprintf('  Factor Q    MSE Y       MSE RGB     PSNR Y (dB)  PSNR RGB (dB)\n');
fprintf('  -----------------------------------------------------------------\n');

for i = 1:numFactores
    fQ = factoresQ(i);

    % DCT 2D y cuantificación
    cuadroDCT = dctQYCbCr(cuadroOrigYUV, fQ);

    % Proceso inverso: descuantificación e IDCT 2D
    cuadroRecYUV = idctQYCbCr(cuadroDCT, fQ);

    % Conversión a RGB para visualización
    recRGB = YCbCr420toRGB(cuadroRecYUV);
    recsRGB{i} = recRGB;

    % Métricas de distorsión
    diffY = double(cuadroOrigYUV{1}) - double(cuadroRecYUV{1});
    mseY = mean(diffY(:).^2);
    psnrY = 10 * log10((255^2) / max(mseY, 1e-10));

    diffRGB = double(cuadroOrigRGB) - double(recRGB);
    mseRGB = mean(diffRGB(:).^2);
    psnrRGB = 10 * log10((255^2) / max(mseRGB, 1e-10));

    mseValores(i)  = mseRGB;
    psnrValores(i) = psnrRGB;

    fprintf('   %-8.1f   %9.3f   %9.3f   %9.2f dB   %11.2f dB\n', ...
        fQ, mseY, mseRGB, psnrY, psnrRGB);
end
fprintf('  -----------------------------------------------------------------\n\n');

% Mosaico visual de fotogramas
figure('Name', 'Test 2.5: Calidad Visual según Factor Q', 'NumberTitle', 'off');
subplot(2, 3, 1); imshow(cuadroOrigRGB); title('Original (Sin cuantificar)');
for i = 1:numFactores
    subplot(2, 3, i + 1);
    imshow(recsRGB{i});
    title(sprintf('Q = %.1f (PSNR: %.2f dB)', factoresQ(i), psnrValores(i)));
end
drawnow;
