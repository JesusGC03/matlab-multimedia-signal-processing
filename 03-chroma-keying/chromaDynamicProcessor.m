function chromaDynamicProcessor(chromavideo_A, backgroundVideo_B, outVideo_C)
%CHROMADYNAMICPROCESSOR Procesa dos videos combinando el croma de A con el fondo B
    % Rango HSV optimizado para deteccion de verde
    greenLower = [0.20, 0.18, 0.18];
    greenUpper = [0.45, 1.00, 1.00];

    MAX_FRAMES = 500;

    readerA = VideoReader(chromavideo_A);
    readerB = VideoReader(backgroundVideo_B);

    targetH = readerA.Height;
    targetW = readerA.Width;

    writerC = VideoWriter(outVideo_C);
    writerC.FrameRate = readerA.FrameRate;
    open(writerC);

    % Elemento estructurante (radio 1) para expansion morfologica
    k_disk = [0 1 0; 1 1 1; 0 1 0];

    frameCount = 0;
    while hasFrame(readerA) && (frameCount < MAX_FRAMES)
        frameCount = frameCount + 1;
        if mod(frameCount, 100) == 0
            disp(['Processed dynamic frame: ', num2str(frameCount)]);
        end

        frameA = readFrame(readerA);

        % Lectura del frame de fondo B con soporte de bucle si B fuera mas corto
        if hasFrame(readerB)
            frameB = readFrame(readerB);
        else
            readerB.CurrentTime = 0;
            frameB = readFrame(readerB);
        end

        % Redimensionar el fondo B a las dimensiones del video A
        if size(frameB, 1) ~= targetH || size(frameB, 2) ~= targetW
            frameB = imresize(frameB, [targetH, targetW]);
        end

        % Conversion a HSV
        hsvA = rgb2hsv(frameA);

        % Mascara verde (evaluando H, S y V)
        greenMask = (hsvA(:,:,1) >= greenLower(1)) & (hsvA(:,:,1) <= greenUpper(1)) & ...
                    (hsvA(:,:,2) >= greenLower(2)) & (hsvA(:,:,2) <= greenUpper(2)) & ...
                    (hsvA(:,:,3) >= greenLower(3)) & (hsvA(:,:,3) <= greenUpper(3));

        % Dilatacion de 1 pixel para absorber la transicion de green-spill en bordes
        greenMask = conv2(double(greenMask), k_disk, 'same') > 0;

        mask_stay   = uint8(~greenMask);
        mask_remove = uint8(greenMask);

        % Composicion croma dinamica
        outFrame = frameA .* mask_stay + frameB .* mask_remove;

        writeVideo(writerC, outFrame);
    end

    close(writerC);
    fprintf('Dumped %s with %d frames\n', string(outVideo_C), frameCount);
end
