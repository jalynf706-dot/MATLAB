%% =========================
%% Part 3.1
%% =========================

load echart.mat

m0 = 65;
bdiffh = [1 -1];

y = conv(echart(m0,:), bdiffh);

figure
subplot(2,1,1)
stem(echart(m0,:))
title('Row 65')

subplot(2,1,2)
stem(y)
title('Filtered Row 65')

% Negative impulses = white-to-black transitions.
% Positive impulses = black-to-white transitions.
% First and last impulses are convolution boundary effects.

neg = find(y < 0);
pos = find(y > 0);

widthE = pos(2) - neg(1);

fprintf('Width of E = %d pixels\n', widthE)


%% =========================
%% Part 3.2
%% =========================

length_y = length(y);
fprintf('Length of y[m0,n] = %d\n', length_y)

tau = max(abs(y))/2;
fprintf('Threshold tau = %.1f\n', tau)

d = abs(y) >= tau;
ell = find(d);

numEdges = length(ell);
fprintf('Number of edge locations = %d\n', numEdges)

figure
stem(ell, ones(size(ell)))
title('Edge Locations')

% The marked edge is AFTER the transition because
% y[n] = x[n] - x[n-1] becomes nonzero at the new pixel.


%% =========================
%% Part 3.3
%% =========================

c0 = 0;
HalfWidth = 2;
rows = 501;
max_iterations = 200;
escape_radius = 10;

x = real(c0) + linspace(-HalfWidth, HalfWidth, rows);
yvals = imag(c0) + linspace(-HalfWidth, HalfWidth, rows);

C = x + 1i*yvals';

Z = zeros(rows);
EscapeTime = zeros(rows);

for k = 1:max_iterations
    Z = Z.^2 + C;

    mask = (EscapeTime == 0) & (abs(Z) > escape_radius);
    EscapeTime(mask) = k;
end

figure
imagesc(x,yvals,EscapeTime)
axis image xy
title('Mandelbrot Set')

% Zoomed view
xCenter = -0.75;
yCenter = 0;
HalfWidth = 0.2;

xZoom = xCenter + linspace(-HalfWidth,HalfWidth,rows);
yZoom = yCenter + linspace(-HalfWidth,HalfWidth,rows);

C = xZoom + 1i*yZoom';

Z = zeros(rows);
EscapeZoom = zeros(rows);

for k = 1:max_iterations
    Z = Z.^2 + C;

    mask = (EscapeZoom == 0) & (abs(Z) > escape_radius);
    EscapeZoom(mask) = k;
end

figure
imagesc(xZoom,yZoom,EscapeZoom)
axis image xy
title('Zoomed Mandelbrot View')
title('Zoomed Mandelbrot View')

pixelSpacing = (2*HalfWidth)/(rows-1);
fprintf('Pixel spacing = %f\n', pixelSpacing)

r2 = find(abs(yvals) == min(abs(yvals)),1);
c2 = find(abs(x-2) == min(abs(x-2)),1);
escape2 = EscapeTime(r2,c2);

rj = find(abs(yvals-1) == min(abs(yvals-1)),1);
cj = find(abs(x) == min(abs(x)),1);
escapeJ = EscapeTime(rj,cj);

fprintf('Escape time of c = 2 = %d\n', escape2)
fprintf('Escape time of c = j = %d\n', escapeJ)

% The Mandelbrot boundary still contains detail
% after zooming
% because it is a fractal. Fractals contain structure at
% arbitrarily small scales, so new detail appears as the
% magnification increases.

%% Save for Part 4

M = double(EscapeTime);
y = yvals;

save('mandelbrot_partB.mat','M','EscapeTime','x','y')

% Creates mandelbrot_partB.mat for Part 4.