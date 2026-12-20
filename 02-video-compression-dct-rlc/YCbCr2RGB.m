% Descripción: Reconstruir una imagen en formato RGB (uint8) a partir de
%              sus componentes digitales Y, Cb, Cr (uint8) invirtiendo el
%              proceso de la Recomendación UIT-R BT.601.

function [imagenRGB] = YCbCr2RGB(Y, Cb, Cr)

    % 1. Conversión interna a double y descuantificación a partir de los niveles digitales
    Ey  = (double(Y) - 16.0) / 219.0;
    ECb = (double(Cb) - 128.0) / 224.0;
    ECr = (double(Cr) - 128.0) / 224.0;

    % 2. Factores de renormalización inversos (porcentaje de colores que
    % tiene como standar)
    Kb = 0.5643; % Kb = 0.5 / 0.886
    Kr = 0.7133; % Kr = 0.5 / 0.701

    Eb_Ey = ECb / Kb;
    Er_Ey = ECr / Kr;

    % 3. Recuperación de las componentes analógicas normalizadas
    Er = Er_Ey + Ey;
    Eb = Eb_Ey + Ey;
    Eg = (Ey - 0.299 * Er - 0.114 * Eb) / 0.587;

    % 4. Desnormalización al rango analógico/digital [0, 255]
    %    uint8 en MATLAB aplica automáticamente saturación [0, 255] y redondeo entero
    R = uint8(round(Er * 255.0));
    G = uint8(round(Eg * 255.0));
    B = uint8(round(Eb * 255.0));

    % 5. Composición de la matriz tridimensional RGB
    imagenRGB = cat(3, R, G, B);

end