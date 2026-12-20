% Descripción: Convertir una imagen RGB (uint8) a sus tres componentes
%              digitales de luminancia y crominancia Y, Cb, Cr (uint8)
%              siguiendo la Recomendación UIT-R BT.601.

function [Y, Cb, Cr] = RGB2YCbCr(imagenRGB)

    % 1. Conversión interna a double para máxima precisión y normalización a [0.0, 1.0]
    imgDouble = double(imagenRGB);
    Er = imgDouble(:, :, 1) / 255.0;
    Eg = imgDouble(:, :, 2) / 255.0;
    Eb = imgDouble(:, :, 3) / 255.0;

    % 2. Construcción de señal de luminancia (Ey) y diferencias de color (Er-Ey, Eb-Ey)
    Ey = 0.299 * Er + 0.587 * Eg + 0.114 * Eb;
    Er_Ey = 0.701 * Er - 0.587 * Eg - 0.114 * Eb;
    Eb_Ey = -0.299 * Er - 0.587 * Eg + 0.886 * Eb;

    % 3. Factores de renormalización al rango [-0.5, +0.5] (Recomendación UIT-R BT.601)
    Kb = 0.5643; % Kb = 0.5 / 0.886
    Kr = 0.7133; % Kr = 0.5 / 0.701

    ECb = Kb * Eb_Ey;
    ECr = Kr * Er_Ey;

    % 4. Cuantificación uniforme a 8 bits con márgenes de trabajo estándar BT.601
    %    Luminancia: 220 niveles (16 a 235)
    %    Crominancias: 225 niveles (16 a 240, centradas en 128)
    Y_  = 219.0 * Ey + 16.0;
    Cb_ = 224.0 * ECb + 128.0;
    Cr_ = 224.0 * ECr + 128.0;

    % 5. Redondeo al entero más próximo y conversión al formato uint8
    Y  = uint8(round(Y_));
    Cb = uint8(round(Cb_));
    Cr = uint8(round(Cr_));

end
