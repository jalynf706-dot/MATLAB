%% =========================
%% Part 5.2.1
%% =========================

M = 30;
wc = 0.5*pi;

n = 0:M;

hd = sin(wc*(n-M/2))./(pi*(n-M/2));
hd(M/2+1) = wc/pi;

wrect = ones(1,M+1);
wham = 0.54 - 0.46*cos(2*pi*n/M);

hRect = hd .* wrect;
hHam = hd .* wham;

Nfft = 16384;

Hrect = fft(hRect,Nfft);
HHam = fft(hHam,Nfft);

w = linspace(0,pi,Nfft/2);

magRect = abs(Hrect(1:Nfft/2));
magHam = abs(HHam(1:Nfft/2));

figure
plot(w/pi,magRect)
grid on
title('Rectangular Window LPF')

figure
plot(w/pi,magHam)
grid on
title('Hamming Window LPF')

wp_rect = w(find(magRect>=0.9,1,'last'))/pi;
ws_rect = w(find(magRect<=0.1,1))/pi;

wp_ham = w(find(magHam>=0.99,1,'last'))/pi;
ws_ham = w(find(magHam<=0.01,1))/pi;

fprintf('Rectangular passband edge = %.4f*pi\n',wp_rect)
fprintf('Rectangular stopband edge = %.4f*pi\n',ws_rect)

fprintf('Hamming passband edge = %.4f*pi\n',wp_ham)
fprintf('Hamming stopband edge = %.4f*pi\n',ws_ham)

% The cutoff frequency should be approximately halfway
% between the passband and stopband edges.


%% =========================
%% Part 5.2.2
%% =========================

dw_rect = ws_rect - wp_rect;
dw_ham = ws_ham - wp_ham;

fprintf('Rectangular transition width = %.4f*pi\n',dw_rect)
fprintf('Hamming transition width = %.4f*pi\n',dw_ham)

% Rectangular windows have narrower transitions but 
% larger ripple.
% Hamming windows have wider transitions but smaller 
% ripple.

M = 60;
n = 0:M;

hd = sin(wc*(n-M/2))./(pi*(n-M/2));
hd(M/2+1) = wc/pi;

wham = 0.54 - 0.46*cos(2*pi*n/M);

h60 = hd .* wham;

H60 = fft(h60,Nfft);
mag60 = abs(H60(1:Nfft/2));

wp60 = w(find(mag60>=0.99,1,'last'))/pi;
ws60 = w(find(mag60<=0.01,1))/pi;

dw60 = ws60 - wp60;

fprintf('M=60 transition width = %.4f*pi\n',dw60)

L30 = 31;
L60 = 61;

C30 = dw_ham*pi*L30;
C60 = dw60*pi*L60;

fprintf('C estimate (M=30) = %.4f\n',C30)
fprintf('C estimate (M=60) = %.4f\n',C60)

% Estimated values:
% C = 19.6895 (M=30)
% C = 19.0444 (M=60)
%
% These measurements are close to 6*pi = 18.85.
% The theoretical Hamming-window approximation is C ≈ 8*pi.


%% =========================
%% Part 5.2.3
%% =========================

wp = 0.60*pi;
ws = 0.64*pi;

dw = ws - wp;

L = ceil((8*pi)/dw);
M = 200;

fprintf('Predicted length L = %d\n',L)
fprintf('Predicted order M = %d\n',L-1)

wco = 0.62*pi;

n = 0:M;

hd = sin(wco*(n-M/2))./(pi*(n-M/2));
hd(M/2+1) = wco/pi;

wham = 0.54 - 0.46*cos(2*pi*n/M);

h = hd .* wham;

H = fft(h,Nfft);
mag = abs(H(1:Nfft/2));

figure
plot(w/pi,mag)
grid on
title('Designed Hamming LPF')

passMag = mag(w/pi <= 0.60);
stopMag = mag(w/pi >= 0.64);

maxRipplePass = max(abs(passMag - 1));
maxRippleStop = max(stopMag);

fprintf('Passband ripple = %f\n',maxRipplePass)
fprintf('Stopband ripple = %f\n',maxRippleStop)

% The filter satisfies the specifications since
% the passband ripple (0.0020) is less than 0.01
% and the stopband ripple (0.001903) is less than 0.01.


%% =========================
%% Part 5.2.4
%% =========================

fs = 10000;

t = 0:1/fs:1-1/fs;

x = cos(2*pi*1500*t) + cos(2*pi*4000*t);

y = conv(x,h,'same');

figure

subplot(2,1,1)
plot(t(1:1000),x(1:1000))
title('Input Signal')
xlabel('Time (s)')
ylabel('Amplitude')

subplot(2,1,2)
plot(t(1:1000),y(1:1000))
title('Filtered Output')
xlabel('Time (s)')
ylabel('Amplitude')

Mfinal = length(h)-1;
slope = -Mfinal/2;

fprintf('Linear phase slope = %f\n',slope)

% Linear phase slope = -100.
%
% 1500 Hz corresponds to 0.3*pi and lies in the passband.
% 4000 Hz corresponds to 0.8*pi and lies in the stopband.
%
% The filter passes the 1500 Hz sinusoid and greatly
% attenuates the 4000 Hz sinusoid.