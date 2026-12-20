function writeRGB(filename, frameSequence, frameNumber)
%WRITERGB escribe en disco un secuencia de imágenes en formato RGB 
%   almacenada en una matriz tipo cell. El formato de escritura es RAW-RGB
%   pudiendo ser leida con la funcion READRGB.
%
% Parametros de entrada
%   o	filename: nombre del fichero de escritura.
%   o	frameSequence: secuencia de cuadros de un video almacenados en un cell. 
%   o	frameNumber: numero de cuadros que se quieren escribir a disco. 
%

fileH = fopen(filename, 'wb');

fprintf('Escribiendo a disco.');
for i=1:min([frameNumber, length(frameSequence)])
    
    fprintf('.');
    %%escritura del plano R
    fwrite(fileH, frameSequence{i}(:,:,1)','uint8');
    %%escritura del plano G
    fwrite(fileH, frameSequence{i}(:,:,2)','uint8');
    %%escritura del plano B
    fwrite(fileH, frameSequence{i}(:,:,3)','uint8');
end

fclose(fileH);