function [valores] = decodRLC(codigoRLC)
%decodRLC implementa la decodificacion RLC
%
% Parametros de entrada
%   - codigoRLC: Un vector fila con la secuencia numérica resultado de la 
%                codificación siguiendo el algoritmo descrito (obtenido con
%                la funcion codRLC). 
%
% Parametros de salida
%   - valores: una secuencia de 64 valores enteros.
%
% Practicas de Television digital 2011-12 
% Ingenieria de Telecomunicaciones
% Universidad Autonoma de Madrid

valores=[];
posicion = 1;

if(codigoRLC(1)==0)
    if(codigoRLC(2)==0)
        valores = zeros(1,64);
        return;
    end
    valores = [valores zeros(1,codigoRLC(2))];
    posicion=3;
end

while(posicion<=length(codigoRLC))
    
    if(codigoRLC(posicion)==0)
        valores = [valores zeros(1,64-length(valores))];
        break;
    end

    valores = [valores codigoRLC(posicion) zeros(1,codigoRLC(posicion+1))];
    
    posicion = posicion+2;
end