function him = plotspecDB(xx,fsamp,Lsect,DBrange)
%PLOTSPECDB plot a Spectrogram as an image in dB
%
% usage: him = plotspecDB(xx,fsamp,Lsect,DBrange)

if nargin < 4
    DBrange = 80;
end

if nargin < 3
    Lsect = 256;
end

if nargin < 2
    fsamp = 8000;
end

Lfft = Lsect;
Noverlap = round(Lsect/2);

[B,F,T] = spectgr(xx,Lfft,fsamp,Lsect,Noverlap);

% Convert to dB
BdB = 20*log10(abs(B) + eps);

% Normalize so maximum is 0 dB
BdB = BdB - max(BdB(:));

% Limit display range
BdB(BdB < -DBrange) = -DBrange;

him = imagesc(T,F,BdB);
axis xy
colormap(1-gray)
colorbar
caxis([-DBrange 0])