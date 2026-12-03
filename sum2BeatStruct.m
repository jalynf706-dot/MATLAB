function sigBeatSum = sum2BeatStruct(sigBeatIn)

sigBeatSum = sigBeatIn;

B = sigBeatIn.Amp;
fc = sigBeatIn.fc;
fDelt = sigBeatIn.fDelt;
phic = sigBeatIn.phic;
phiDelt = sigBeatIn.phiDelt;

sigBeatSum.f1 = fc + fDelt;
sigBeatSum.f2 = fc - fDelt;

sigBeatSum.X1 = (B/2)*exp(1j*(phic + phiDelt));
sigBeatSum.X2 = (B/2)*exp(1j*(phic - phiDelt));

end