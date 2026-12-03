%--- make a plot of sum of cosines
% Create a single stream and designate it as the current global stream:
thisClass = RandStream('mt19937ar','Seed',1);
dt = 1/800;
XX = rand(thisClass,1,3).*exp(2i*pi*rand(thisClass,1,3)); %--Random amplitude and phases
freq = 20;
ccsum = zeros(1,500);
for kx = 1:length(XX)
    for kt = 1:500
        t = kt*dt;
        Ak = abs(XX(kx));
        phik = angle(XX(kx));
        ccsum(kt) = ccsum(kt) + Ak*cos(2*pi*freq*t + phik);
        tt(kt) = t;
    end
end
plot(tt,ccsum) %-- Plot the sum sinusoid
grid on, zoom on, shg

% My vectorization
dt = 1/800;
XX = rand(thisClass,1,3).*exp(2i*pi*rand(thisClass,1,3)); %--Random amplitude and phases
freq = 20;
ccsum = zeros(1,500);
tt = (1:500)*dt; 
ccsum = sum(abs(XX(:)) .* cos(2*pi*freq*tt + angle(XX(:))),1);
plot(tt,ccsum, "r--") %-- Plot the sum sinusoid
grid on, zoom on, shg