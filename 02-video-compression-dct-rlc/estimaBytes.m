function [bytesEstimado] = estimaBytes(secuencia)
%EstimaBytes calcula el numero necesario de bytes para codificar una
%secuencia de datos utilizando Huffman
%
% Parametros de entrada:
%   - secuencia: una matriz de valores enteros
%
% Parametros de salida
%   - bytesEstimado: El número estimado de bytes para codificar la secuencia
%                    mediante Huffman (perfectamente adaptado a la fuente)
%

%%desplazamiento para comenzar en 0
minimo = min(min(secuencia));
maximo = max(max(secuencia));

secuencia = secuencia-minimo;

%calculo del histograma de valores
histograma = zeros(maximo-minimo+1,1);

for i=1:length(secuencia)
    histograma(secuencia(i)+1) = histograma(secuencia(i)+1)+1;
end

probabilidades = histograma./sum(histograma);

info = probabilidades.*log2(probabilidades);
info(find(isnan(info)))=0;
entropia = -sum(info);

%%calculo estimado bytes salida
bytesEstimado = entropia*length(secuencia)/8;