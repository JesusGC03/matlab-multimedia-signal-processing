function [frameSequence, frameNumber] = readYUV420(filename, width, height, numFrames)
%READYUV420 Función para lectura de secuencias RAW-YUV 4:2:0 de disco.
%   Devuelve los datos en un cell de Nx1, conteniendo en cada posición un cell
%   con los tres planos de color {Y, Cb, Cr}.
%
% Parámetros de entrada:
%   o filename:   Nombre del fichero de vídeo.
%   o width:      Ancho de imagen del vídeo en píxeles.
%   o height:     Alto de imagen del vídeo en píxeles.
%   o numFrames:  Número de cuadros que se quieren leer (0 para leer todo el fichero).
%
% Parámetros de salida:
%   o frameSequence: Vector tipo cell (Nx1) con celdas {Y, Cb, Cr}.
%   o frameNumber:   Número de frames leídos con éxito.

fileH = fopen(filename, 'rb');
if fileH == -1
    error('No se pudo abrir el fichero %s', filename);
end

frameNumber = 0;
frameSequence = cell(0, 1);

fprintf('Leyendo frames YUV 4:2:0.');
w2 = width / 2;
h2 = height / 2;

while ~feof(fileH)
    if numFrames ~= 0 && frameNumber >= numFrames
        break;
    end

    % 1. Lectura del plano de luminancia Y (width x height)
    frameY = fread(fileH, [width, height], 'uint8=>uint8');
    if feof(fileH) || numel(frameY) < (width * height)
        break;
    end

    % 2. Lectura del plano de crominancia Cb (width/2 x height/2)
    frameCb = fread(fileH, [w2, h2], 'uint8=>uint8');
    if feof(fileH) || numel(frameCb) < (w2 * h2)
        break;
    end

    % 3. Lectura del plano de crominancia Cr (width/2 x height/2)
    frameCr = fread(fileH, [w2, h2], 'uint8=>uint8');
    if feof(fileH) || numel(frameCr) < (w2 * h2)
        break;
    end

    % Transposición de matrices para compatibilidad con representación en MATLAB
    Y  = frameY';
    Cb = frameCb';
    Cr = frameCr';

    frameNumber = frameNumber + 1;
    frameSequence{frameNumber, 1} = {Y, Cb, Cr};
    fprintf('.');
end

fclose(fileH);
fprintf('\n%d frames YUV leidas correctamente.\n', frameNumber);
end

