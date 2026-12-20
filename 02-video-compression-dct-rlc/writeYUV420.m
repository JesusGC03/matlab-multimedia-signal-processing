function writeYUV420(filename, frameSequence, frameNumber)
%WRITEYUV420 Escribe en disco una secuencia de imágenes en formato RAW-YUV 4:2:0
%   almacenada en una matriz tipo cell {Y, Cb, Cr}.
%
% Parámetros de entrada:
%   o filename:      Nombre del fichero de salida.
%   o frameSequence: Secuencia de cuadros en estructura cell (Nx1).
%   o frameNumber:   Número de cuadros que se desean escribir a disco.

fileH = fopen(filename, 'wb');
if fileH == -1
    error('No se pudo abrir el fichero de salida %s', filename);
end

fprintf('Escribiendo secuencia YUV 4:2:0 a disco.');
totalFrames = min([frameNumber, length(frameSequence)]);

for i = 1:totalFrames
    fprintf('.');
    cuadro = frameSequence{i};

    % 1. Escritura del plano de luminancia Y
    fwrite(fileH, uint8(cuadro{1})', 'uint8');

    % 2. Escritura del plano de crominancia Cb
    fwrite(fileH, uint8(cuadro{2})', 'uint8');

    % 3. Escritura del plano de crominancia Cr
    fwrite(fileH, uint8(cuadro{3})', 'uint8');
end

fclose(fileH);
fprintf('\n%d frames YUV escritas con exito en %s.\n', totalFrames, filename);
end

