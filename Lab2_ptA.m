dbstop if error
[xn,tn] = coscos(2,3,20,1)
whos %to see all variables
t2 = t1;
cos2= cos(2*pi*3*t2);
whos %to check variables are correct size now
dbcont

%step through by setting break point or
dbstop in coscos at 4
[xn,tn] = coscos(2,3,20,1)
dbstep %use as needed to move through each line
whos %check how variables are created through each line to find issues

%part 2 inputs
mySig.freq = 3;
mySig.complexAmp = 4*exp(1j*pi/6);

dur = 3;
start = -1;
dt = 1/(32*mySig.freq);

mySigWithVals = makeCosVals(mySig, dur, start, dt);

plot(mySigWithVals.times, mySigWithVals.values)
grid on
xlabel('Time (s)')
ylabel('Amplitude')
title('x(t) = A cos(2\pift + \phi)')

%part 3 inputs
cosIn(1).freq = 3;
cosIn(1).complexAmp = 4*exp(1j*pi/6);

cosIn(2).freq = 5;
cosIn(2).complexAmp = 2*exp(1j*pi/4);

sigOut = addCosVals(cosIn,3,-1,1/(32*5));

plot(sigOut.times,sigOut.values)
grid on
xlabel('Time (s)')
ylabel('Amplitude')
title('Sum of Cosines')

%Part 4 inputs
%nStart = round(fs*tStart) + 1;
fs = 4000
nStart1 = round(4000*.6) + 1;
N1 = round(.5*4000) + 1;
nStop1 = nStart1 + N1-1;

nStart2 = round(4000*.2) + 1;
N2 = round(1.6*4000) + 1;
nStop2 = nStart2 + N2 - 1;

xLong = zeros(1, nStop2);

t1 = 0:1/fs:.5;
x1 = cos(2*pi*1200*t1);

t2 = 0:1/fs:1.6;
x2 = cos(2*pi*750*t2);

xLong(nStart1:nStop1) = xLong(nStart1:nStop1) + x1;
xLong(nStart2:nStop2) = xLong(nStart2:nStop2) + x2;

t = (0:length(xLong)-1)/fs;
plotspec(xLong, fs, 256);
title('Spectrogram of Sum Signal')

%part 5 inputs
%Part B
fs = 8000;
dt = 1/fs;

sigBeat.Amp = 50;
sigBeat.fc = 800;
sigBeat.phic = 0;

sigBeat.fDelt = 30;
sigBeat.phiDelt = pi/4;

sigBeat.t1 = 0;
sigBeat.t2 = 4.04;

sigBeat = sum2BeatStruct(sigBeat);

cosIn(1).freq = sigBeat.f1;
cosIn(1).complexAmp = sigBeat.X1;

cosIn(2).freq = sigBeat.f2;
cosIn(2).complexAmp = sigBeat.X2;

sigOut = addCosVals(cosIn, sigBeat.t2-sigBeat.t1, sigBeat.t1, dt);
sigBeat.times = sigOut.times;
sigBeat.values = sigOut.values;

plot(sigBeat.times(1:1000),sigBeat.values(1:1000))
grid on
title('Beat Signal')
xlabel('Time (s)')
ylabel('Amplitude')

%part C
%Using the product-to-sum identity, the beat 
% signal can be written as the sum of two sinusoids:
% b(t)=25cos⁡(2π830t+π/4)+25cos⁡(2π770t+π/4)
% Therefore, the two-sided spectrum contains spectral 
% lines at f=±770fHz and f=±830fHz. The spectrogram 
% confirms the existence of these frequency components
% by showing horizontal lines at the predicted frequencies.

%Part D
plotspec(sigBeat.values + j*1e-12,fs,512);
grid on
shg
%The spectrogram shows two distinct horizontal spectral lines at approximately 770 Hz 
% and 830 Hz, along with their corresponding negative-frequency components at −770 Hz 
% and −830 Hz due to the two-sided display. These frequencies agree with the spectrum 
% obtained mathematically from the product-to-sum identity. The spectral lines remain 
% constant over the entire duration of the signal because both sinusoidal components 
% are present throughout the entire 4.04-second interval. The frequency separation of
% 60 Hz corresponds to twice the modulation frequency fΔ=30f_\Delta = 30fΔ​=30 Hz.

