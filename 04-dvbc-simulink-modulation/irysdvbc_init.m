% IRYSDVBC_INIT Preloads workspace variables for irysdvbc.slx

% Copyright 2008-2016 The MathWorks, Inc.

my_modelo = "64QAM"; % Opciones: "4QAM", "16QAM", "64QAM", "256QAM"

switch my_modelo
    case "4QAM"
        prmDVBC.bitsPerMTpl = 2;
    case "16QAM"
        prmDVBC.bitsPerMTpl = 4;
    case "64QAM"
        prmDVBC.bitsPerMTpl = 6;
    case "256QAM"
        prmDVBC.bitsPerMTpl = 8;
    otherwise
        error('Modulacion no soportada: usa 4QAM, 16QAM, 64QAM o 256QAM.');
end

prmDVBC.bitsPerByte = 8;
prmDVBC.MPEG2DatRateBitPerS = 9.6e6;
prmDVBC.rawMPEG2DataPcktLen = 184;
prmDVBC.MPEG2TrnsprtPcktLen = 188;
prmDVBC.MPEG2TrnsprtFramePer = prmDVBC.bitsPerByte * prmDVBC.MPEG2TrnsprtPcktLen / prmDVBC.MPEG2DatRateBitPerS;
prmDVBC.MPEG2PcktsPerSprFrm = 8;
prmDVBC.MPEG2TrnsSuperFrame = prmDVBC.MPEG2PcktsPerSprFrm * prmDVBC.MPEG2TrnsprtPcktLen;
prmDVBC.PRBSSeqPeriodBytes = prmDVBC.MPEG2TrnsSuperFrame - 1;
prmDVBC.PRBSSeqPeriodBits = prmDVBC.bitsPerByte * prmDVBC.PRBSSeqPeriodBytes;
prmDVBC.RSCodewordLength = 204;
prmDVBC.CableChanFrameLen = prmDVBC.RSCodewordLength * (prmDVBC.bitsPerByte / prmDVBC.bitsPerMTpl);
prmDVBC.CableChanFrmPeriod = prmDVBC.MPEG2TrnsprtFramePer;
prmDVBC.RCosineSampsPerSym = 8;
prmDVBC.CableSymbolPeriod = prmDVBC.CableChanFrmPeriod / (prmDVBC.RCosineSampsPerSym * prmDVBC.CableChanFrameLen);
prmDVBC.RCosineFilterSpan = 16;
prmDVBC.TxRxSymbolSampDelay = prmDVBC.CableChanFrameLen + (2*prmDVBC.RCosineFilterSpan/2);
prmDVBC.DeintrlvrAlignDelay = prmDVBC.RSCodewordLength  - (2*prmDVBC.RCosineFilterSpan/2) * (prmDVBC.bitsPerMTpl / prmDVBC.bitsPerByte);
prmDVBC.ConvIntlNumBranches = 12;
prmDVBC.ConvIntlCellDepth = 17;

%%
% Compute pulse shaping filter coefficients for use in Transmitter and
% Receiver
num = rcosdesign(0.15,prmDVBC.RCosineFilterSpan,prmDVBC.RCosineSampsPerSym);

% Compute signal power for EbNo
M = 2.^prmDVBC.bitsPerMTpl;
constPoints = qammod((0:M-1)', M, 'gray');
constPower  = mean(abs(constPoints).^2);
prmDVBC.constPower = constPower;
sigPower = constPower / prmDVBC.RCosineSampsPerSym;

% [EOF]
