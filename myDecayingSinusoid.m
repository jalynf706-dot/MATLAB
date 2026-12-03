function xDecay= myDecayingSinusoid(A, b, omega, phi, fs, tStart, tEnd)
tt = tStart : 1/fs : tEnd;
xDecay = A * exp(-b .* tt) .* cos(omega * tt + phi);
end
