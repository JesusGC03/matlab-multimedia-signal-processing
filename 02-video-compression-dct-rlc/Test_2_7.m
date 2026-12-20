% Descripción:
%   - Estimación de bytes para codificar 'Bus_352x288x420x20.yuv' con estimaTamanoCodificacion
%     variando el factorQ (1, 1.5, 2, 4, 8).
%   - Comparativa frente a los formatos sin comprimir RAW-RGB y RAW-YUV 4:2:0.
%   - Análisis de asimetría de tamaño entre cuadro 1 (Intra) y cuadros 2..20 (Inter).
%   - Comparativa experimental entre 'coastguard_176x144.yuv' y 'highway_176x144.yuv'
%     (75 cuadros QCIF cada una, Q=2.0).

clear; close all; clc;

fprintf('--- Test 2.7: Estimación de Tamaño, Compresión y Análisis Espaciotemporal ---\n');

nombreBus = 'Bus_352x288x420x20.yuv';
if ~exist(nombreBus, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreBus), 'file')
    nombreBus = fullfile('VIDEOS E IMAGENES', nombreBus);
end

anchoBus = 352;
altoBus  = 288;
numFramesBus = 20;

% 1. Lectura de Bus
fprintf('  Leyendo secuencia Bus (%dx%d, %d cuadros)...\n', anchoBus, altoBus, numFramesBus);
[secBusYUV, totalFramesBus] = readYUV420(nombreBus, anchoBus, altoBus, numFramesBus);

bytesRawRGB_Bus = anchoBus * altoBus * 3 * totalFramesBus;
bytesRawYUV_Bus = anchoBus * altoBus * 1.5 * totalFramesBus;

factoresQ = [1, 1.5, 2, 4, 8];
numFactores = length(factoresQ);

bytesEstimadosPorFactor = cell(numFactores, 1);
bytesTotalesBus = zeros(numFactores, 1);

fprintf('  Estimando tamaño de Bus para diferentes factores Q...\n');
for i = 1:numFactores
    fQ = factoresQ(i);
    secCod = codificacionBasica(secBusYUV, fQ);
    bytesCuadros = estimaTamanoCodificacion(secCod);
    bytesEstimadosPorFactor{i} = bytesCuadros;
    bytesTotalesBus(i) = sum(bytesCuadros);
end

fprintf('\n  Tabla de compresión (Secuencia Bus - 20 cuadros):\n');
fprintf('  --------------------------------------------------------------------------------------------\n');
fprintf('  Factor Q   Bytes Totales   Cuadro 1 (Intra)   Media Inter (2..20)   CR vs RGB   CR vs YUV   Bitrate\n');
fprintf('  --------------------------------------------------------------------------------------------\n');

fps = 25;
for i = 1:numFactores
    bTotal  = bytesTotalesBus(i);
    bC1     = bytesEstimadosPorFactor{i}(1);
    bInter  = mean(bytesEstimadosPorFactor{i}(2:end));
    crRGB   = bytesRawRGB_Bus / bTotal;
    crYUV   = bytesRawYUV_Bus / bTotal;
    bitrate = (bTotal * 8 / (totalFramesBus / fps)) / 1000;

    fprintf('    %-8.1f   %9.1f B     %9.1f B        %10.1f B        %6.2f:1     %5.2f:1   %7.1f kbps\n', ...
        factoresQ(i), bTotal, bC1, bInter, crRGB, crYUV, bitrate);
end
fprintf('  --------------------------------------------------------------------------------------------\n');
fprintf('  RAW-RGB: %d B (%.2f MB) | RAW-YUV: %d B (%.2f MB)\n\n', ...
    bytesRawRGB_Bus, bytesRawRGB_Bus/(1024^2), bytesRawYUV_Bus, bytesRawYUV_Bus/(1024^2));

% 2. Comparativa Coastguard vs Highway (75 cuadros cada una, Q=2.0)
nombreCoast = 'coastguard_176x144.yuv';
if ~exist(nombreCoast, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreCoast), 'file')
    nombreCoast = fullfile('VIDEOS E IMAGENES', nombreCoast);
end

nombreHigh = 'highway_176x144.yuv';
if ~exist(nombreHigh, 'file') && exist(fullfile('VIDEOS E IMAGENES', nombreHigh), 'file')
    nombreHigh = fullfile('VIDEOS E IMAGENES', nombreHigh);
end

anchoQCIF = 176;
altoQCIF  = 144;
numFramesExp = 75;
factorQ_exp = 2.0;

fprintf('  Codificando Coastguard y Highway (%d cuadros, Q=%.1f)...\n', numFramesExp, factorQ_exp);
[secCoastYUV, ~] = readYUV420(nombreCoast, anchoQCIF, altoQCIF, numFramesExp);
[secHighYUV, ~]  = readYUV420(nombreHigh, anchoQCIF, altoQCIF, numFramesExp);

secCodCoast = codificacionBasica(secCoastYUV, factorQ_exp);
secCodHigh  = codificacionBasica(secHighYUV, factorQ_exp);

bytesCoast = estimaTamanoCodificacion(secCodCoast);
bytesHigh  = estimaTamanoCodificacion(secCodHigh);

totalCoast = sum(bytesCoast);
totalHigh  = sum(bytesHigh);
bytesRawQCIF_YUV = anchoQCIF * altoQCIF * 1.5 * numFramesExp;

fprintf('\n  Comparativa Coastguard vs Highway (75 cuadros QCIF, Q=2.0):\n');
fprintf('    RAW-YUV 4:2:0:          Coastguard = %d B | Highway = %d B\n', bytesRawQCIF_YUV, bytesRawQCIF_YUV);
fprintf('    Comprimido estimado:    Coastguard = %.1f B (%.1f KB) | Highway = %.1f B (%.1f KB)\n', ...
    totalCoast, totalCoast/1024, totalHigh, totalHigh/1024);
fprintf('    Tasa compresión (YUV):  Coastguard = %.2f:1 | Highway = %.2f:1\n', ...
    bytesRawQCIF_YUV/totalCoast, bytesRawQCIF_YUV/totalHigh);
fprintf('    Bitrate medio (@25fps): Coastguard = %.1f kbps | Highway = %.1f kbps\n', ...
    (totalCoast*8/(numFramesExp/fps))/1000, (totalHigh*8/(numFramesExp/fps))/1000);
fprintf('    Cuadro 1 (Intra):       Coastguard = %.1f B | Highway = %.1f B\n', bytesCoast(1), bytesHigh(1));
fprintf('    Media Inter (2..75):    Coastguard = %.1f B | Highway = %.1f B\n', mean(bytesCoast(2:end)), mean(bytesHigh(2:end)));
fprintf('    -> Highway comprime %.2fx más que Coastguard debido al fondo estático.\n\n', totalCoast/totalHigh);
