% Descripción: Decodificador híbrido de vídeo básico. Reconstruye la secuencia
%              cuadro a cuadro a partir de los coeficientes DCT cuantificados y
%              la realimentación de la imagen predicción temporal.
%
% Entradas:
%   secuenciaCodificada  - Cell array (Nx1) con los cuadros diferencia DCT cuantificados
%   factorQ              - Factor de cuantificación
%
% Salida:
%   secuenciaReconstruida - Cell array (Nx1) con los cuadros {Y, Cb, Cr} reconstruidos

function [secuenciaReconstruida] = decodificacionBasica(secuenciaCodificada, factorQ)

    numFrames = length(secuenciaCodificada);
    secuenciaReconstruida = cell(numFrames, 1);

    % Inicialización de la predicción inicial (cuadro negro: ceros)
    primerCuadro = secuenciaCodificada{1};
    prediccion = {zeros(size(primerCuadro{1})), ...
                  zeros(size(primerCuadro{2})), ...
                  zeros(size(primerCuadro{3}))};

    % Bucle de decodificación cuadro a cuadro
    for k = 1:numFrames
        diffDCT = secuenciaCodificada{k};

        % 1. Descuantificación e IDCT 2D de la imagen diferencia
        diffRec = idctQYCbCr(diffDCT, factorQ);

        % 2. Reconstrucción sumando la predicción actual y la diferencia recuperada
        reconstruida = reconstruyeIm(prediccion, diffRec);

        % 3. Almacenamiento del cuadro decodificado
        secuenciaReconstruida{k, 1} = reconstruida;

        % 4. Actualización del predictor para el siguiente cuadro
        prediccion = reconstruida;
    end

end

