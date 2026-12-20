% Descripción: Convierte una secuencia de vídeo en formato YUV 4:2:0 (cell array Nx1)
%              a formato RGB aplicando interpolación de crominancias a 4:4:4 y
%              la matriz de transformación inversa UIT-R BT.601.
%
% Entrada:
%   secuenciaYUV - Cell array (Nx1) donde cada posición contiene {Y, Cb, Cr}
%
% Salida:
%   secuenciaRGB - Cell array (Nx1) con imágenes RGB [H x W x 3] en formato uint8

function [secuenciaRGB] = secYUV2RGB(secuenciaYUV)

    numFrames = length(secuenciaYUV);
    secuenciaRGB = cell(numFrames, 1);

    for k = 1:numFrames
        secuenciaRGB{k, 1} = YCbCr420toRGB(secuenciaYUV{k});
    end

end

