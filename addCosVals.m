function sigOut = addCosVals(cosIn, dur, tstart, dt)
freq = [cosIn.freq];
X = [cosIn.complexAmp];

A = abs(X);
phi = angle(X);
tt = tstart:dt:(tstart + dur);

xx = sum(A.' .* cos(2*pi*freq.'*tt + phi.'),1);

sigOut.times = tt;
sigOut.values = xx;

end