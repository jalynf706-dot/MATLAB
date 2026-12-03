function sigOut = makeCosVals(sigIn, dur, tstart, dt)

freq = sigIn.freq;
X = sigIn.complexAmp;

A = abs(X);
phi = angle(X);

tt = tstart:dt:(tstart+dur);
xx = A*cos(2*pi*freq*tt + phi);

sigOut.freq = freq;
sigOut.complexAmp = X
sigOut.times = tt;
sigOut.values = xx;

end