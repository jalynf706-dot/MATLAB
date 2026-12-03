%Part 1
fs = 8000;
dt = 1/fs;
tt = 0:dt:6;

phiDelta = 2*pi*rand;
phiC = 2*pi*rand;

x = 12*cos(2*pi*6*tt + phiDelta).*cos(2*pi*1400*tt + phiC);

plotspec(x,fs,256)
colorbar
grid on

plotspec(x,fs,512)
plotspec(x,fs,1024)
plotspec(x,fs,2048)
%My lowest number
plotspec(x,fs,64)
Lsect = 1800;
Tsect = Lsect/fs;
Tsect

%Part 2
fs = 8000;

f_start = 300;
f_end = 2100;
t_end = 3;

f0 = f_start;
mu = (f_end - f_start)/t_end;

t = 0:1/fs:t_end;

x = cos(2*pi*(f0*t + 0.5*mu*t.^2));

disp(f0)
disp(mu)

% Force two-sided display
plotspec(x + 1j*1e-12, 1/fs);
grid on;
title('Two-Sided Spectrogram of Chirp');
colorbar;

%1500 fs
fs = 1500;
t = 0:1/fs:3;

f0 = 300;
mu = 600;

x = cos(2*pi*(f0*t + 0.5*mu*t.^2));

plotspec(x + 1j*1e-12, 1/fs);
title('Chirp Spectrum, fs = 1500 Hz');
grid on;

%Part 3
T = 1;
fs = 1000;

tt = 0:1/fs:5-1/fs;

x = abs(sin(2*pi*tt/T));

          % actual period after rectification
TSECT = T*fs;     % 500 samples

Lsect = 5000;       % nearest power of 2

plotspec(x,fs,Lsect);
ylim([0 20])

title('Spectrogram of x(t)=|sin(2\pi t/T)|')

%The visible harmonic frequencies are approximately:
% 0 Hz (DC)
% 2 Hz
% 4 Hz
% 6 Hz
% 8 Hz
% 10 Hz
% The fundamental frequency is 2 Hz.
% 
% Although the original sine wave sin(2πt/T) has period 
% T = 1 s (fundamental frequency 1 Hz), the full-wave 
% rectified signal |sin(2πt/T)| repeats every T/2 = 0.5 s 
% because the negative half-cycles are folded upward. Therefore,

% T0 = T/2 = 0.5 s
% f0 = 1/T0 = 1/(T/2) = 2/T = 2 Hz.






%Part 4
a1 = 2/(pi*(1-4*1^2));
a3 = 2/(pi*(1-4*3^2));

dBdiff = 20*log10(abs(a1)/abs(a3));

fprintf('a1 = %.4f\n',a1)
fprintf('a3 = %.4f\n',a3)
fprintf('Difference = %.2f dB\n',dBdiff)
%A factor of two in amplitude corresponds to
% 20log10(2) = 6.02 dB.
% Therefore, doubling the amplitude increases 
% the signal level by approximately 6 dB.

T = 1;
fs = 1000;

tt = 0:1/fs:5-1/fs;
x = abs(sin(2*pi*tt/T));

Lsect = 5000;      % one period (500 samples) rounded to nearest power of 2

plotspecDB(x,fs,Lsect,80);

ylim([0 120]);
title('plotspecDB, 80 dB Range');

%Harmonics go to 110

%Part 5
[x,fs] = audioread('ah.wav');

Lsect = 512;

plotspecDB(x,fs,Lsect,80);

title('ah.wav Spectrogram');
ylim([0 1500]);

harmonics = [230 460 690 920 1150 1380];

spacing = mean(diff(harmonics));

f0 = spacing;
T0 = 1/f0;

f0
T0