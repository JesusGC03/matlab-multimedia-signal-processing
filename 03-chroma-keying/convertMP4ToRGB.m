function convertMP4ToRGB(videoFile, outFile)
%MP4TORGB Convierte un video MP4 a formato RGB sin comprimir
    disp("Convert video file: " + videoFile + " to " + outFile);
    videoReader = VideoReader(videoFile);

    maxframes = 500;

    videoWriter = VideoWriter(outFile);
    open(videoWriter);

    i = 0;
    while hasFrame(videoReader) && (i < maxframes)
        i = i + 1;
        frame = readFrame(videoReader);

        if size(frame, 3) == 1
            frame = repmat(frame, 1, 1, 3);
        end

        writeVideo(videoWriter, frame);
        if mod(i, 100) == 0
            disp(['Processed ', num2str(i), ' frames']);
        end
    end

    close(videoWriter);
end
