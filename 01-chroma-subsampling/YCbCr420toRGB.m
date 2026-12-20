% Descripción: Reconstruye una imagen en formato RGB (uint8) directamente
%              a partir del cell array {Y, Cb, Cr} en formato YCbCr 4:2:0.
%
% Entrada:
%   YCbCr420  - Cell array {Y, Cb, Cr} en formato 4:2:0
%
% Salida:
%   imagenRGB - Imagen tridimensional uint8 reconstruida
function [imagenRGB] = YCbCr420toRGB(YCbCr420)

    % 1. Interpolación de crominancias a estructura 4:4:4
    YCbCr444 = conv420to444(YCbCr420);

    % 2. Conversión de espacio de color YCbCr 4:4:4 a RGB
    Y  = YCbCr444{1};
    Cb = YCbCr444{2};
    Cr = YCbCr444{3};

    imagenRGB = YCbCr2RGB(Y, Cb, Cr);

end
