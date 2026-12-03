%For TA 
% 3.1
dbstop if error
[xn,tn] = coscos(2,3,20,1)
whos
t2 = t1;
cos2 = cos(2*pi*3*t2);
whos
dbcont

dbstop in coscos at 4
[xn,tn] = coscos(2,3,20,1);
dbstep
whos

% 3.2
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

%3.3
ss(1).freq = 21; ss(1).complexAmp = exp(j*pi/4);
ss(2).freq = 15; ss(2).complexAmp = 2i;
ss(3).freq = 9; ss(3).complexAmp = -4;
%
dur = 1;
tstart = -0.5;
dt = 1/(21*32); %-- use the highest frequency to define ∆ t

ssOut = addCosVals( ss, dur, tstart, dt );

plot( ssOut.times, ssOut.values )
%T_0 = .33 or 1/3
%f_0 = 3hz
%Period (T_0) is 1/f_0

%3.4
%nStart = round(fs*tStart) + 1;
%nStop = nStart+length(x)-1;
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

%3.5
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

sound(sigBeat.values,fs)
plotspec(sigBeat.values + j*1e-12,fs,512);
grid on
shg