% Descripción: Invierte el proceso de cuantificación e IDCT 2D por bloques 8x8
%              a los tres planos {Y, Cb, Cr} de una imagen cuantificada.
%
% Entradas:
%   YCbCrDCT - Cell array {Y_dct, Cb_dct, Cr_dct}
%   factorQ  - Escalar multiplicador de cuantificación
%
% Salida:
%   YCbCr    - Cell array {Y_rec, Cb_rec, Cr_rec} reconstruido

function [YCbCr] = idctQYCbCr(YCbCrDCT, factorQ)

    numPlanos = length(YCbCrDCT);
    YCbCr = cell(1, numPlanos);

    for p = 1:numPlanos
        YCbCr{p} = idctQ(YCbCrDCT{p}, factorQ);
    end

end

