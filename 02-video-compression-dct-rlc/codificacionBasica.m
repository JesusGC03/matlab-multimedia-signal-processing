% Descripción: Codificador híbrido de vídeo básico sin compensación de movimiento.
%              Opera en lazo cerrado para evitar la deriva (drift) con el decodificador:
%              en cada iteración descuantifica y reconstruye el cuadro para actualizar
%              la predicción temporal. Cuadro inicial (Intra) predicho a cero.
%
% Entradas:
%   secuenciaYCbCr     - Cell array (Nx1) donde cada celda contiene {Y, Cb, Cr}
%   factorQ            - Factor de cuantificación
%
% Salida:
%   secuenciaCodificada - Cell array (Nx1) con los cuadros diferencia transformados y cuantificados

function [secuenciaCodificada] = codificacionBasica(secuenciaYCbCr, factorQ)

    numFrames = length(secuenciaYCbCr);
    secuenciaCodificada = cell(numFrames, 1);

    % Inicialización de la predicción inicial (cuadro negro: ceros)
    primerCuadro = secuenciaYCbCr{1};
    prediccion = {zeros(size(primerCuadro{1})), ...
                  zeros(size(primerCuadro{2})), ...
                  zeros(size(primerCuadro{3}))};

    % Bucle de codificación cuadro a cuadro
    for k = 1:numFrames
        cuadroActual = secuenciaYCbCr{k};

        % 1. Cálculo de imagen diferencia con la predicción actual
        diffIm = diferenciaIm(cuadroActual, prediccion);

        % 2. Transformada DCT 2D y cuantificación por bloques 8x8
        diffDCT = dctQYCbCr(diffIm, factorQ);

        % 3. Almacenamiento del cuadro codificado
        secuenciaCodificada{k, 1} = diffDCT;

        % 4. Actualización de la predicción en lazo cerrado (IDCT + descuantificación)
        diffRec = idctQYCbCr(diffDCT, factorQ);
        prediccion = reconstruyeIm(prediccion, diffRec);
    end

end

