% Descripción: Convierte una imagen en formato YCbCr 4:2:2 a YCbCr 4:4:4.
%              Mantiene intacto el plano de luminancia Y e interpola 1:2
%              horizontalmente los planos Cb y Cr para recuperar el tamaño original.
%
% Entradas:
%   YCbCr422 - Cell array {Y, Cb, Cr} en formato 4:2:2
%   metodo   - (Opcional) Método de interpolación de imresize ('nearest',
%              'bilinear', 'bicubic'). Por defecto: 'nearest'.
%
% Salida:
%   YCbCr444 - Cell array {Y, Cb, Cr} en formato 4:4:4

function [YCbCr444] = conv422to444(YCbCr422, metodo)

    if nargin < 2
        metodo = 'nearest';
    end

    Y  = YCbCr422{1};
    Cb = YCbCr422{2};
    Cr = YCbCr422{3};

    filas = size(Y, 1);
    columnas = size(Y, 2);

    % Interpolación horizontal 1:2 en crominancias para igualar a luminancia
    Cb444 = imresize(Cb, [filas, columnas], metodo);
    Cr444 = imresize(Cr, [filas, columnas], metodo);

    YCbCr444 = {Y, Cb444, Cr444};

end
