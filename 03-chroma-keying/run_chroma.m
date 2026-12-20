% Script principal para ejecucion de procesadores chroma (P3 IRyS)
clear;
clc;

% Archivos de entrada
video_chroma   = 'pussycat.mp4';
img_background = 'moon_surface.jpeg';
video_bkg      = 'medusas.mp4';

% Archivos de salida
out_static  = 'chroma_out_1.avi';
out_dynamic = 'chroma_out_dynamic.avi';

% Comprobacion de rutas si se ejecuta desde dentro de codigos/ o desde la raiz
if ~isfile(video_chroma) && isfile(fullfile('..', video_chroma))
    video_chroma   = fullfile('..', video_chroma);
    img_background = fullfile('..', img_background);
    video_bkg      = fullfile('..', video_bkg);
end

disp('=== 1. Procesamiento Chroma Estatico ===');
chromaStaticProcessor(video_chroma, img_background, out_static);

disp('=== 2. Procesamiento Chroma Dinamico ===');
chromaDynamicProcessor(video_chroma, video_bkg, out_dynamic);

disp('=== Procesamiento completado con exito ===');
