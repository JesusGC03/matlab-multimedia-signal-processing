% Descripción: Convierte una secuencia de vídeo en formato RGB (cell array Nx1)
%              a formato YUV 4:2:0 utilizando las transformadas UIT-R BT.601
%              y el submuestreo de crominancia 2:1 horizontal y vertical.
%
% Entrada:
%   secuenciaRGB - Cell array (Nx1) con imágenes RGB [H x W x 3]
%
% Salida:
%   secuenciaYUV - Cell array (Nx1), donde cada posición contiene a su vez
%                  un cell {Y, Cb, Cr} con Y a resolución completa y Cb, Cr submuestreados

function [secuenciaYUV] = secRGB2YUV(secuenciaRGB)

    numFrames = length(secuenciaRGB);
    secuenciaYUV = cell(numFrames, 1);

    for k = 1:numFrames
        secuenciaYUV{k, 1} = RGBtoYCbCr420(secuenciaRGB{k});
    end

end

