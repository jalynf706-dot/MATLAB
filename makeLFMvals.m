function sigOut = makeLFMvals( sigLFM, dt )

if( nargin < 2 )
    dt = 1/8000;
end

tt = sigLFM.t1 : dt : sigLFM.t2;

mu = sigLFM.slope/2;

f0 = sigLFM.f1 - sigLFM.slope*sigLFM.t1;

psi = 2*pi*( f0*tt + mu*tt.*tt );

xx = real( sigLFM.complexAmp * exp(j*psi) );

sigOut.times = tt;
sigOut.values = xx;
end
