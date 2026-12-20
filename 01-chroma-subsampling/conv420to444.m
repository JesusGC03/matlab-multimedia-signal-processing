% Descripción: Convierte una imagen en formato YCbCr 4:2:0 a YCbCr 4:4:4.
%              Mantiene intacto el plano de luminancia Y e interpola 1:2
%              horizontal y verticalmente los planos Cb y Cr para recuperar
%              las dimensiones originales de Y.
%
% Entradas:
%   YCbCr420 - Cell array {Y, Cb, Cr} en formato 4:2:0
%   metodo   - (Opcional) Método de interpolación de imresize ('nearest',
%              'bilinear', 'bicubic'). Por defecto: 'nearest'.
%
% Salida:
%   YCbCr444 - Cell array {Y, Cb, Cr} en formato 4:4:4

function [YCbCr444] = conv420to444(YCbCr420, metodo)

    if nargin < 2
        metodo = 'nearest';
    end

    Y  = YCbCr420{1};
    Cb = YCbCr420{2};
    Cr = YCbCr420{3};

    filas = size(Y, 1);
    columnas = size(Y, 2);

    % Interpolación horizontal y vertical para recuperar dimensiones de Y
    Cb444 = imresize(Cb, [filas, columnas], metodo);
    Cr444 = imresize(Cr, [filas, columnas], metodo);

    YCbCr444 = {Y, Cb444, Cr444};

end
