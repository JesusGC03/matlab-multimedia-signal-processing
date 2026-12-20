% Descripción: Calcula la imagen diferencia entre una imagen de referencia
%              y una imagen de predicción plano a plano (referencia - prediccion).
%              Garantiza operaciones en double para preservar valores negativos.
%
% Entradas:
%   referencia - Cell array {Y, Cb, Cr} de la imagen a codificar
%   prediccion - Cell array {Y, Cb, Cr} de la imagen de predicción
%
% Salida:
%   diferencias - Cell array {diffY, diffCb, diffCr} en formato double

function [diferencias] = diferenciaIm(referencia, prediccion)

    numPlanos = length(referencia);
    diferencias = cell(1, numPlanos);

    for p = 1:numPlanos
        diferencias{p} = double(referencia{p}) - double(prediccion{p});
    end

end

