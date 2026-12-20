% Descripción: Estima el número de bytes necesarios para codificar una secuencia
%              de vídeo comprimida mediante codificación híbrida. Aplica a cada
%              bloque 8x8 de cada plano la transformada ZigZag, codificación RLC y
%              la estimación entrópica de longitud Huffman mediante blkproc.
%
% Entrada:
%   secuencia      - Cell array (Nx1) con los cuadros codificados {Y_dct, Cb_dct, Cr_dct}
%
% Salida:
%   bytesEstimados - Vector (Nx1) con la estimación de bytes para cada cuadro de la secuencia

function [bytesEstimados] = estimaTamanoCodificacion(secuencia)

    numFrames = length(secuencia);
    bytesEstimados = zeros(numFrames, 1);

    % Función anónima para procesar cada bloque 8x8: ZigZag -> RLC -> Huffman
    funBloque = @(b) estimaBytes(codRLC(ZigZag(b)));

    fprintf('Estimando tamano de codificacion.');
    for k = 1:numFrames
        fprintf('.');
        cuadroCod = secuencia{k};
        bytesCuadro = 0;

        for p = 1:length(cuadroCod)
            plano = cuadroCod{p};
            matrizBytesBloques = blkproc(plano, [8, 8], funBloque);
            bytesCuadro = bytesCuadro + sum(matrizBytesBloques(:));
        end

        bytesEstimados(k, 1) = bytesCuadro;
    end
    fprintf('\nEstimacion completada para %d cuadros.\n', numFrames);

end

