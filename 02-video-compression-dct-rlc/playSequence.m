function playSequence(frameSequence, frameNumber, fps)
% PLAYSEQUENCE visualización de secuencias de video almacenadas en una
% estructura 'cell' que han sido obtenidas con la funcion READRGB
%
%   Parametros de entrada
%   o	frameSequence: secuencia de cuadros de un video almacenados en tipo cell con formato RGB.
%   o	fps: velocidad a la que se desea reproducir el video (en cuadros por segundo).
%

frameTime = 1/fps; %%calculo del tiempo de espera por cada cuadro
fHandle = figure;

tic %%comenzamos a medir el tiempo
for i=1:min([frameNumber, length(frameSequence)])
    
    targetTime=frameTime*i; %%calculo del tiempo de visualización para el frame
    imshow(uint8(frameSequence{i}));
       
    figure(fHandle);
    
    %%espera hasta que toque la siguiente imagen o bien un tiempo minimo
    %%para que se muestre la imagen actual;
    pause(max([targetTime-toc,0.001]));
    eTime=toc;
end
disp(sprintf('%d frames reproducidas en %f segundos (%f frames/segundo)', i, eTime, i/eTime));