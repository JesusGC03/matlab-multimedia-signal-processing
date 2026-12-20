% Descripción: Convierte una imagen en formato YCbCr 4:4:4 a YCbCr 4:2:0.
%              Mantiene intacto el plano de luminancia Y y aplica submuestreo
%              2:1 tanto horizontal como verticalmente (factor 0.5) a los
%              planos Cb y Cr.
%
% Entradas:
%   YCbCr444 - Cell array {Y, Cb, Cr} en formato 4:4:4
%   metodo   - (Opcional) Método de interpolación de imresize ('nearest',
%              'bilinear', 'bicubic'). Por defecto: 'nearest'.
%
% Salida:
%   YCbCr420 - Cell array {Y, Cb, Cr} en formato 4:2:0

function [YCbCr420] = conv444to420(YCbCr444, metodo)

    if nargin < 2
        metodo = 'nearest';
    end

    Y  = YCbCr444{1};
    Cb = YCbCr444{2};
    Cr = YCbCr444{3};

    filas = size(Y, 1);
    columnas = size(Y, 2);

    % Submuestreo 2:1 horizontal y vertical en crominancias
    filas420 = round(filas / 2);
    columnas420 = round(columnas / 2);

    Cb420 = imresize(Cb, [filas420, columnas420], metodo);
    Cr420 = imresize(Cr, [filas420, columnas420], metodo);

    YCbCr420 = {Y, Cb420, Cr420};

end
