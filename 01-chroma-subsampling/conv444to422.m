% Descripción: Convierte una imagen en formato YCbCr 4:4:4 a YCbCr 4:2:2.
%              Mantiene intacto el plano de luminancia Y y submuestrea 2:1
%              horizontalmente (mitad de columnas) los planos Cb y Cr.
%
% Entradas:
%   YCbCr444 - Cell array {Y, Cb, Cr} en formato 4:4:4
%   metodo   - (Opcional) Método de interpolación de imresize ('nearest',
%              'bilinear', 'bicubic'). Por defecto: 'nearest'.
%
% Salida:
%   YCbCr422 - Cell array {Y, Cb, Cr} en formato 4:2:2

function [YCbCr422] = conv444to422(YCbCr444, metodo)

    if nargin < 2
        metodo = 'nearest';
    end

    Y  = YCbCr444{1};
    Cb = YCbCr444{2};
    Cr = YCbCr444{3};

    filas = size(Y, 1);
    columnas = size(Y, 2);

    % Submuestreo horizontal 2:1 en crominancias (mismas filas, mitad de columnas)
    columnas422 = round(columnas / 2);

    Cb422 = imresize(Cb, [filas, columnas422], metodo);
    Cr422 = imresize(Cr, [filas, columnas422], metodo);

    YCbCr422 = {Y, Cb422, Cr422};

end
