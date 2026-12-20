function chromaStaticProcessor(videoFile, backgroundImage, outVideoFile)
%CHROMASTATICPROCESSOR Procesador de video con fondo croma estatico
    % Rangos HSV optimizados para eliminacion precisa de fondo verde
    greenLower = [0.20, 0.18, 0.18];
    greenUpper = [0.45, 1.00, 1.00];

    MAX_FRAMES = 500;

    RGB_file = "video_rgb";
    convertMP4ToRGB(videoFile, RGB_file);

    videoReader = VideoReader(RGB_file + ".avi");

    bkg = imread(backgroundImage);
    background = imresize(bkg, [videoReader.Height, videoReader.Width]);

    videoWriter = VideoWriter(outVideoFile);
    videoWriter.FrameRate = videoReader.FrameRate;
    open(videoWriter);

    % Elemento estructurante (radio 1) para expansion morfologica
    k_disk = [0 1 0; 1 1 1; 0 1 0];

    i = 0;
    while hasFrame(videoReader) && (i < MAX_FRAMES)
        i = i + 1;
        if mod(i, 100) == 0
            disp(['Processed ', num2str(i), ' frames']);
        end
        frame = readFrame(videoReader);

        % Conversion a formato HSV
        hsvFrame = rgb2hsv(frame);

        % Mascara binaria para deteccion del color verde (H, S y V)
        greenMask = (hsvFrame(:,:,1) >= greenLower(1)) & (hsvFrame(:,:,1) <= greenUpper(1)) & ...
                    (hsvFrame(:,:,2) >= greenLower(2)) & (hsvFrame(:,:,2) <= greenUpper(2)) & ...
                    (hsvFrame(:,:,3) >= greenLower(3)) & (hsvFrame(:,:,3) <= greenUpper(3));

        % Dilatacion de 1 pixel para absorber la transicion de green-spill en bordes
        greenMask = conv2(double(greenMask), k_disk, 'same') > 0;

        mask_stay   = uint8(~greenMask);
        mask_remove = uint8(greenMask);

        % Aplicar la mascara y componer con la imagen de fondo
        newframe = frame .* mask_stay + background .* mask_remove;

        writeVideo(videoWriter, newframe);
    end

    close(videoWriter);
    fprintf('Dumped %s with %d frames\n', string(outVideoFile), i);
end
