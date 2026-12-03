%Decaying Sinusoid inputs
%Variables
A = 6;
b = 0.9;
freq = 60;
omega = 2*pi*freq;
phi = pi/3;
fs = 1000;
tStart = 0;
tEnd = 3;
%Plot
xs = myDecayingSinusoid(A, b, omega, phi, fs, tStart, tEnd);
ts = tStart : 1/fs : tEnd;
lt= length(ts);
plot(ts,xs(1:lt), 'b-', ts, 2*xs(1:lt), 'r--'), grid on; xlabel('TIME(sec)')

%Audio Read Section
[xx,fs] = audioread('ece2026lab1.wav'); %download wav. file and put here
len = length(xx); %total # of samples
dur = len / fs; % time vector for the audio signal
tStart = round(0.25*fs)+ 1;
tEnd = round(0.50*fs) + 1;
tt = (0:len-1)/fs;
plot(tt(tStart:tEnd), xx(tStart:tEnd)), grid on; 
xlabel('Time(sec)');ylabel('Amp')

%Flip Decay
A = 6;
b = 0.9;
omega = 2*pi*60;
phi = pi/3;
fs = 1000;
tStart = 0;
tEnd = 3;

xDecay = myDecayingSinusoid(A,b,omega,phi,fs,tStart,tEnd);

Lx = length(xDecay);
zxDecayReversed = xDecay(end:-1:1);
tt = tStart:1/fs:tEnd;
plot(tt, zxDecayReversed), grid on