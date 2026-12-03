%Part 1
fs=8000; tt=0:1/fs:0.5;
xx = cos(4000*pi*tt);
tt=0:1/fs:0.5; yy=xx+cos(1600*pi*tt);
plotspec(yy+j*1e-9,fs,1024); colorbar
plotspec(yy+j*1e-9,fs,128); colorbar

%WLarge section length (1024): better frequency
% resolution, worse time resolution.

% Small section length (128): better time 
% resolution, worse frequency resolution.

%Part 2
myLFMsig.f1 = 200;
myLFMsig.t1 = 0;
myLFMsig.t2 = 1.5;
myLFMsig.slope = 1800;
myLFMsig.complexAmp = 10*exp(j*0.3*pi);

mu = myLFMsig.slope/2;
f0 = myLFMsig.f1 - myLFMsig.slope*myLFMsig.t1;
phi = angle(myLFMsig.complexAmp);

mu
f0
phi

dt = 1/8000;

outLFMsig = makeLFMvals(myLFMsig,dt);
size(outLFMsig.values)

sound(outLFMsig.values,8000)

plotspec(outLFMsig.values + 1j*1e-12, 8000, 512);
colorbar

%Part 3
fs = 4000;
xLong = zeros(1,fs*2.5+1);

freqs = [440 523.25 659.26 880 659.26 523.25 440];
starts = [0 0.25 0.5 0.75 1.0 1.25 1.5];
durs = [0.2 0.2 0.2 1.65 1.40 1.15 0.90];

for k = 1:length(freqs)
    t = 0:1/fs:durs(k);
    x = cos(2*pi*freqs(k)*t);
    nStart = round(fs*starts(k)) + 1;
    nStop = nStart + length(x) - 1;
    xLong(nStart:nStop) = xLong(nStart:nStop) + x;
end
soundsc(xLong,fs)

plotspec(xLong + 1j*1e-12,fs,256);
colorbar
% A4: 440 Hz, starts at 0 s, ends at 0.2 s
% C5: 523.25 Hz, starts at 0.25 s, ends at 0.45 s

%Part 4
% psi(t) = 2*pi*(fc*t + (gamma/beta)*exp(beta*t))
% x(t) = A*cos(psi(t))
fs = 4000;
dt = 1/fs;

sigFMexp.Amp = 7.7;
sigFMexp.fc = 395;
sigFMexp.gamma = 5;
sigFMexp.beta = 1.77;

sigFMexp.t1 = 0;
sigFMexp.t2 = 3.04;

outFM = makeFMexpVals(sigFMexp,dt);

plotspec(outFM.values + j*1e-12,fs,512);
colorbar
grid on
title('Two-Sided Spectrogram of Exponential FM Signal')

%Part 5
% fi(t) = fc - alpha(beta)(sin(2pi(beta)t + gamma))
% fi,max = 600 + 40*1.5 = 660 Hz
% fi,min = 600 - 40*1.5 = 540 Hz
% The instantaneous frequency varies sinusoidally between
% 540 Hz and 660 Hz.


fs = 4000;
dt = 1/fs;

sigFMsin.Amp = 7.7;
sigFMsin.fc = 600;
sigFMsin.alpha = 40;
sigFMsin.beta = 1.5;
sigFMsin.gamma = 0;

sigFMsin.t1 = 0;
sigFMsin.t2 = 5.04;

outFMsin = makeFMsinVals(sigFMsin,dt);

plotspec(outFMsin.values + j*1e-12,fs,256);
colorbar
grid on