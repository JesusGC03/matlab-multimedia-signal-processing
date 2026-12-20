% Descripción: Convierte directamente una imagen en formato RGB (uint8)
%              a formato YCbCr 4:2:0 encadenando la conversión de color UIT-R
%              BT.601 y el submuestreo de crominancias.
%
% Entrada:
%   imagenRGB - Imagen tridimensional uint8 devuelta por imread
%
% Salida:
%   YCbCr420  - Cell array {Y, Cb, Cr} con Y a resolución completa y
%               Cb, Cr submuestreados 2:1 horizontal y verticalmente.

function [YCbCr420] = RGBtoYCbCr420(imagenRGB)

    % 1. Conversión de espacio de color RGB a YCbCr 4:4:4
    [Y, Cb, Cr] = RGB2YCbCr(imagenRGB);

    % 2. Submuestreo de crominancias a estructura 4:2:0
    YCbCr444 = {Y, Cb, Cr};
    YCbCr420 = conv444to420(YCbCr444);

end
