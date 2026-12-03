%3.1 B

% Length-7 averager
b = (1/7)*ones(1,7);

% Input frequency
w0 = 0.2*pi;

% Frequency response at w0
n = 0:6;
H = sum(b .* exp(-1j*w0*n));

magH = abs(H)        % 0.3740
phaseH = angle(H)    % -1.8850 rad = -0.6*pi

%3.1 C
% Delay from phase
nd = -phaseH/w0      % nd = 3

%3.1 D
% Output amplitude
A = 1.8*magH;

% Total delay
n5 = 3 + nd;

% Output signal
y[n] = A*cos(0.2*pi*(n-n5))

%3.1 E
% Frequencies nulled by a length-7 averager

m = 1:3;
wnull = 2*pi*m/7;
wnull

%3.1 F
% Nulling filter for x[n] = 1 + cos(0.4*pi*n)

w0 = 0.4*pi;

b0 = 1;
b1 = -2*cos(w0);
b2 = 1;

b = [b0 b1 b2]

DC = sum(b)
