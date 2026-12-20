function [codigoRLC] = codRLC(valores)
%codRLC implementa la codificacion RLC
%
% Parametros de entrada
%   - valores: una secuencia de 64 valores enteros.
%
% Parametros de salida
%   - codigoRLC: Un vector fila con la secuencia numérica resultado de la 
%                codificación siguiendo el algoritmo descrito. 
%

inicio=1;
fin=1;

longitud = length(valores);
codigoRLC=[];
while(1)
    if(inicio>=longitud)
        break;
    end
    
    fin = inicio+1;
    while(fin<=longitud && valores(fin)==0)
            fin = fin + 1;
    end
    if(fin>longitud)
        if(valores(inicio)==0)
            codigoRLC = [codigoRLC 0 0];
        else
            codigoRLC = [codigoRLC valores(inicio) 0 0];
        end
    else
        if(inicio==1 && valores(inicio)==0)
            numCeros=fin-1;
        else
            numCeros=fin-inicio-1;
        end
        codigoRLC = [codigoRLC valores(inicio) numCeros];
    end
    inicio = fin;
end