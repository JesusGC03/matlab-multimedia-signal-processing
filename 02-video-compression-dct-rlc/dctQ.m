% Descripción: Aplica la Transformada Discreta del Coseno (DCT 2D) y
%              cuantificación por bloques de 8x8 píxeles sobre un plano de imagen.
%
% Entradas:
%   planoImagen - Matriz 2D correspondiente a un plano de imagen
%   factorQ     - Escalar multiplicador de la matriz de cuantificación Q
%
% Salida:
%   planoDCT    - Matriz 2D de coeficientes DCT cuantificados y redondeados

function [planoDCT] = dctQ(planoImagen, factorQ)

    % Carga de matriz base de cuantificación psicovisual Q (8x8)
    matrizQ;

    % Matriz de cuantificación escalada por factorQ
    Q_efectiva = Q .* factorQ;

    % Aplicación de DCT 2D y cuantificación por bloques 8x8 con redondeo
    planoDCT = blkproc(double(planoImagen), [8, 8], @(b) round(dct2(b) ./ Q_efectiva));

end

