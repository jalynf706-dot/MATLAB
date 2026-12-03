x = 10;
y = [1 2 3 4 5];
yy = [123;456];

xx= -.2:.01:.3;
zz= exp(-.1*(0:20)); zzReversed = zz(length(zz):-1:1);

M = 200;
x = 1:M;
yy=cos(.001*pi*x.*x);
plot(x,yy,'ro-')

%plot f(u,v) = u^2 + v^2 vs. (u,v). Should be parabolic. Avoid Nested for
%loops. Use Meshgrid
u=-20:0.5:20;
v=-20:.5:20;
[uu,vv] = meshgrid(u,v);
mesh(u,v,uu.*uu+vv.*vv)

function [xx,tt] = goodcos(ff, dur)
tt= 0:1/(100*ff):dur;
xx=real(exp(2i*pi*ff*tt));
end

zvect([1+j,j,3-4*j,exp(j*pi),exp(2j*pi/3)])

z1 = 2*exp(-j*pi/4);
z2 = sqrt(3) + j;
zvect([z1 z2], 'b-')
hold on
zcoords
ucplot
hold off
zprint([z1 z2])

z1con = conj(z1);
z2con = conj(z2);
z1inv = 1/z1;
z2inv = 1/z2;
zvect ( [z1con z2con z1inv z2inv], '-b')
zprint = ([z1con z2con z1inv z2inv])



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
plot(tt,ccsum) %-- Plot the sum sinusoid
grid on, zoom on, shg