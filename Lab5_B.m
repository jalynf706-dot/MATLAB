%4.1.1 B
w0 = 0.46*pi;

nd = 3;

phase_slope = -nd
% A delay of 3 samples requires a phase slope of -3 because
% phase = -w*nd.
% The phase of y[n] is not shown as -1.38*pi because phase is
% defined modulo 2*pi.
% -1.38*pi + 2*pi = 0.62*pi
% Therefore -1.38*pi and 0.62*pi represent the same signal.


%4.1.1 C
w0 = 0.46*pi;

wc = w0;
% The input frequency is 0.46*pi.
% An ideal HPF passes frequencies above the cutoff
% and rejects frequencies below the cutoff.
% Therefore the smallest cutoff frequency that removes
% the input sinusoid is wc = 0.46*pi.


%4.1.2 A
Aout = 1.58;
phi = 0.78*pi;

% y[n] = 1.58*cos(0.46*pi*n + 0.78*pi)

% The input frequency (0.46*pi) lies in the passband since
% 0.46*pi < 0.58*pi.
% Therefore the sinusoid passes through the filter.
% The amplitude is reduced from 1.8 to 1.58 and a phase shift
% of 0.78*pi is added.


%4.1.2 B
w0 = 0.46*pi;
phi = 0.78*pi;

nd = (2*pi - phi)/w0
% The displayed phase is wrapped into the range [-pi,pi].
% The actual phase corresponding to a delay of 7 samples is
% phi = -0.46*pi*7 = -3.22*pi
% Adding 2*(2*pi) gives phi = 0.78*pi
% which matches the phase shown by the GUI.


%4.1.2 C
Aout = 0.217;
phi = -0.22*pi;

% Output in Aout*cos(w0*n + phi) form:
% y[n] = 0.217*cos(0.46*pi*n - 0.22*pi)

w0 = 0.46*pi;
phi = -0.22*pi;

nd = (15-1)/2
% y[n] = 0.217*cos(0.46*pi*(n-7))

% The input frequency is 0.46*pi.
% The HPF cutoff frequency is 0.58*pi.
% Since 0.46*pi < 0.58*pi, the input frequency
% lies in the stopband.
% An ideal HPF would completely remove this sinusoid.
% The practical length-15 FIR HPF is only an 
% approximation to an ideal filter, so the stopband
% gain is not exactly zero.
% Therefore a small sinusoid remains at the output 
% with amplitude 0.217.