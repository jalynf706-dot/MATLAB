%3.1(a)
%f=15, Nyquist= >30
%Sampling Theorem, aliasing is avoided when 
%the sampling rate exceeds twice the highest
%frequency component.

%3.1(b)
%f=15, fs=20
%The discrete-time frequency is ω^=2πf0/fs =3pi/2 
%subtract 2π to obtain the aliased frequency −π/2. 
%cosine is an even function so, w=+-pi/2

%3.1(c)
% x(t)=cos⁡(2πf0t+ϕ), which complex amplitudes 
% 1/2e^jϕ and 1/2e^−jϕ 
% The positive-frequency spectral
% line therefore has complex amplitude 1/2e^jπ/4. Sampling
% changes the frequency location of the spectral lines 
% but does not change their complex amplitudes

%3.1(d)
%Using ω̂ = 2πf0/fs, f=12, fs=20 we get ω̂ = 2π(12)/20 = 1.2π.
% Since this value is outside the interval [-π,π],
% we subtract 2π to get -0.8π. Therefore, the two
% spectral lines are located at ±0.8π. This occurs
% because aliasing folds frequencies back into the
% principal interval.

%3.1(e)
%The positive-frequency spectral line has a complex
% amplitude of 0.5e^(-π/4). When aliasing occurs, the
% spectral line moves to a new frequency location, but
% its associated complex amplitude remains the same. 
% Therefore, the magnitude is 0.5 and the phase is -π/4.

%3.1(f)
%Multiple input frequencies can produce the same output
% signal because of aliasing. Frequencies that differ by
% multiples of the sampling rate map to the same 
% discrete-time frequency. By choosing the correct input
% phase for each aliased frequency, the reconstructed 
% signal can have the same output frequency and phase.
%Examples are 2 Hz, 18 Hz, and 22 Hz. 
% For 2 Hz and 22 Hz,
% the output phase is the same as the input phase, so 
% φ = -3π/4. 
% For 18 Hz, aliasing causes the positive-
% frequency component to originate from the negative-
% frequency component, which reverses the phase sign. 
% Therefore, φ = +3π/4.

%3.1(g)
%To obtain an output frequency of 4 Hz from an input
% frequency of 15 Hz, the signal must alias. Since 
% the desired output phase is -π/4 while the input 
% phase is +π/4, the aliased output must come from 
% the negative-frequency component. Using 15 = fs - 4 
% gives fs = 19 Hz. Sampling at 19 Hz causes the 15 Hz 
% input to alias to 4 Hz and changes the phase from 
% +π/4 to -π/4.


%3.2
A = 2;
fc = 800;
alpha = 1000;
beta = 1.5;
gamma = 0;

fs = 4000;
t = 0:1/fs:2;

x = A*cos(2*pi*fc*t + alpha*cos(2*pi*beta*t + gamma));

plotspec(x + 1j*1e-12, fs, 128)
colorbar
grid on

%The spectrogram exhibits the correct instantaneous 
% frequency whenever the trace remains below the 
% Nyquist frequency of 2000 Hz. When the instantaneous
% frequency exceeds 2000 Hz, aliasing occurs and the 
% frequency folds back into the observable range. 
% This causes the turning points at the top of the 
% spectrogram and produces the repeating up-and-down pattern.


%3.3
fs = 8000;
dt = 1/fs;
tt = 0:dt:6;

phiDelta = 2*pi*rand;
phiC = 2*pi*rand;

x = 12*cos(2*pi*6*tt + phiDelta).*cos(2*pi*1400*tt + phiC);

% Original spectrogram
figure
plotspec(x+j*1e-9,fs,4096)
title('Original Beat Note Signal')
ylim([1350 1450])
colorbar
grid on

% Downsample by 3
x3 = x(1:3:end);
fs3 = fs/3;

% Spectrogram after downsampling
figure
plotspec(x3+j*1e-9,fs3,4096)
title('Downsampled by 3')
ylim([1250 1280])
colorbar
grid on

fs_new = 8000/3;

f1 = 1394;
f2 = 1406;

alias1 = abs(fs_new - f1);
alias2 = abs(fs_new - f2);

fprintf('Aliased frequency 1 = %.1f Hz\n',alias1)
fprintf('Aliased frequency 2 = %.1f Hz\n',alias2)

%Aliased content identified: New spectral components 
% appear near 1261 Hz and 1273 Hz in the downsampled 
% signal. These frequencies were not present in the 
% original beat-note signal and were created by aliasing.
% The original components at 1394 Hz and 1406 Hz exceed
% the new Nyquist frequency of 1333 Hz after downsampling
% by 3, so they fold back into the spectrum and appear 
% near 1261 Hz and 1273 Hz.
