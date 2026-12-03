function sigOut = makeFMexpVals(sigFMexp,dt)

if nargin < 2
    dt = 1/8000;
end

tt = sigFMexp.t1:dt:sigFMexp.t2;

psi = 2*pi*(sigFMexp.fc*tt + ...
    (sigFMexp.gamma/sigFMexp.beta) ...
    *exp(sigFMexp.beta*tt));

xx = sigFMexp.Amp*cos(psi);

sigOut.times = tt;
sigOut.values = xx;

end
