% Descripción: Aplica DCT 2D y cuantificación por bloques 8x8 a los tres
%              planos {Y, Cb, Cr} de una imagen en formato YUV.
%
% Entradas:
%   YCbCr    - Cell array {Y, Cb, Cr} con los planos de la imagen
%   factorQ  - Escalar multiplicador de cuantificación
%
% Salida:
%   YCbCrDCT - Cell array {Y_dct, Cb_dct, Cr_dct} con los planos cuantificados

function [YCbCrDCT] = dctQYCbCr(YCbCr, factorQ)

    numPlanos = length(YCbCr);
    YCbCrDCT = cell(1, numPlanos);

    for p = 1:numPlanos
        YCbCrDCT{p} = dctQ(YCbCr{p}, factorQ);
    end

end

