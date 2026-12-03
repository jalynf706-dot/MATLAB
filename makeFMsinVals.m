function sigOut = makeFMsinVals(sigFMsin, dt)

if nargin < 2
    dt = 1/8000;
end

tt = sigFMsin.t1:dt:sigFMsin.t2;

psi = 2*pi*sigFMsin.fc*tt + ...
    sigFMsin.alpha*cos(2*pi*sigFMsin.beta*tt + ...
    sigFMsin.gamma);

xx = sigFMsin.Amp*cos(psi);

sigOut.times = tt;
sigOut.values = xx;

end