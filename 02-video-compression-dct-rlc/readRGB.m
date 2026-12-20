function [frameSequence frameNumber] = readRGB(filename, width , height, numFrames)
%READRGB funcion para lectura de secuencias RAW-RGB de disco. Devuelve los datos 
% en un 'cell' con una entrada para cada cuadro.
%
% Parametros de entrada: 
%   o	filename: nombre del fichero de video.
%   o	width: ancho de imagen del video.
%   o	height: alto de imagen del video.
%   o	numFrames: número de cuadros que se quieren leer del fichero. La función 
%                  de lectura parará cuando se alcanza dicho número o el final de fichero.
%
% Parametros de salida
%   o	frameSequence: un vector tipo cell conteniendo en cada posición una imagen RGB (en el formato habitual de Matlab).
%   o	frameNumber: numero de frames leídas.
%

fileH = fopen(filename, 'rb');

frameNumber=0;
frameSequence=cell(1,1);

fprintf('Leyendo frames.');
while(~feof(fileH))    

    fprintf('.');

    if(numFrames~=0)
        if(frameNumber>=numFrames)
            break;
        end
    end               

    %%lectura del plano de color R 
    frameR = uint8(fread(fileH, [width, height], 'uint8'));
    if(feof(fileH))
        break;
    end

    %%lectura del plano de color G
    frameG = uint8(fread(fileH, [width, height], 'uint8'));
    if(feof(fileH))
        break;
    end
    
    %%lectura del plano de color B 
    frameB = uint8(fread(fileH, [width, height], 'uint8'));
    
    %%se transponen las matrices para que matlab las muestre 
    %%de forma correcta
    frame(:,:,1) = frameR';
    frame(:,:,2) = frameG';
    frame(:,:,3) = frameB';
    
    frameSequence{frameNumber+1,1}=frame;
%     
    frameNumber = frameNumber+1;
end
fclose(fileH);
fprintf('\n%d frames leidas', frameNumber);