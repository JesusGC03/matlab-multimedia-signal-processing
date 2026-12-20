% Descripción:
%   - Lectura y visualización de imágenes RGB ('barrasRGB.bmp' y 'PeppersRGB.bmp').
%   - Descomposición y visualización de los 3 canales por separado (R, G, B).
%   - Composición y visualización de imagen RGB con planos intercambiados (BGR).

clear; close all; clc;

addpath('../IRyS_LAB_P1_Aux');

imagenes = {'barrasRGB.bmp', 'PeppersRGB.bmp'};

fprintf('--- Test 1.1: Descomposición y Permutación de Canales RGB ---\n');

for k = 1:length(imagenes)
    nombreImg = imagenes{k};
    if ~exist(nombreImg, 'file')
        nombreImg = [upper(nombreImg(1)) nombreImg(2:end)];
    end
    
    img = imread(nombreImg);
    [alto, ancho, ~] = size(img);
    R = img(:, :, 1);
    G = img(:, :, 2);
    B = img(:, :, 3);
    img_BGR = cat(3, B, G, R);
    
    fprintf('  %-14s -> Tamaño: %dx%d px | Canales R, G, B extraídos y BGR compuesto.\n', ...
        nombreImg, alto, ancho);
    
    figure('Name', ['Test 1.1: ' nombreImg], 'NumberTitle', 'off');
    subplot(2, 3, 1); imshow(img); title('Original RGB');
    subplot(2, 3, 2); imshow(R);   title('Canal R');
    subplot(2, 3, 3); imshow(G);   title('Canal G');
    subplot(2, 3, 4); imshow(B);   title('Canal B');
    subplot(2, 3, 5); imshow(img_BGR); title('Permutado BGR');
    drawnow;
end
fprintf('\n');
