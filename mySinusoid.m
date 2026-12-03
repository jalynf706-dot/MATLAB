function xs = mySinusoid(amp, freq, pha, fs, tsta, tend)
%tsta = starting time in sec
%tend = ending time in sec
tt= tsta : 1/fs : tend;
xs = amp*cos(freq*2*pi*tt+pha);
end
