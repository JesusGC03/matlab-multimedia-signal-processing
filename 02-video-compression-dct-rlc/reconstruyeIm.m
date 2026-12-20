% Descripción: Reconstruye una imagen sumando la predicción y la señal
%              diferencia plano a plano (prediccion + diferencias).
%
% Entradas:
%   prediccion  - Cell array {Y, Cb, Cr} de la imagen de predicción
%   diferencias - Cell array {diffY, diffCb, diffCr} con las diferencias
%
% Salida:
%   reconstruida - Cell array {Y, Cb, Cr} con la imagen reconstruida

function [reconstruida] = reconstruyeIm(prediccion, diferencias)

    numPlanos = length(prediccion);
    reconstruida = cell(1, numPlanos);

    for p = 1:numPlanos
        reconstruida{p} = double(prediccion{p}) + double(diferencias{p});
    end

end

