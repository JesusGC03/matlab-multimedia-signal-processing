% Descripción: Invierte el proceso de cuantificación y aplica la transformada
%              inversa DCT 2D (IDCT) por bloques de 8x8 píxeles sobre un plano.
%
% Entradas:
%   planoDCT - Matriz 2D de coeficientes DCT cuantificados
%   factorQ  - Escalar multiplicador de la matriz de cuantificación Q
%
% Salida:
%   planoRec - Matriz 2D reconstruida tras descuantificación e IDCT

function [planoRec] = idctQ(planoDCT, factorQ)

    % Carga de matriz base de cuantificación psicovisual Q (8x8)
    matrizQ;

    % Matriz de cuantificación escalada por factorQ
    Q_efectiva = Q .* factorQ;

    % Descuantificación e IDCT 2D por bloques 8x8 con redondeo entero
    planoRec = blkproc(double(planoDCT), [8, 8], @(b) round(idct2(b .* Q_efectiva)));

end

