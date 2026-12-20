clear variables;
close all;

fprintf('\n-----------------------------\nTEST de decodificación y visualización\n-----------------------------\n');
fprintf('\nIMPORTANTE: Compruebe que el video decodificado se visualiza correctamente');
load datostest2;
secDecodificada = decodificacionBasica(secuenciaTest,1);
secRGB = secYUV2RGB(secDecodificada);
playSequence(secRGB,50,25);
