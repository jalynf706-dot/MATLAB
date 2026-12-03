%% =========================
%% Part 4.1
%% =========================

load('mandelbrot_partB.mat')

figure
imagesc(x,y,M)
axis image xy
colormap(gray(256))
title('Grayscale Mandelbrot Image')


%% =========================
%% Part 4.2
%% =========================

yh = conv2(M,[1 -1]);
yv = conv2(M,[1; -1]);

figure
subplot(1,2,1)
imagesc(yh)
axis image
title('Vertical Edges')

subplot(1,2,2)
imagesc(yv)
axis image
title('Horizontal Edges')

yvh = conv2(yv,[1 -1]);
yhv = conv2(yh,[1; -1]);

figure
subplot(1,2,1)
imagesc(yvh)
axis image
title('yvh')

subplot(1,2,2)
imagesc(yhv)
axis image
title('yhv')

% Row filtering detects vertical edges.
% Column filtering detects horizontal edges.
% Most pixels are gray because neighboring 
% values are similar.
% yvh and yhv are identical because convolution
% is commutative.


%% =========================
%% Part 4.3
%% =========================

L = 5;

yav = conv2(M,ones(L,L)/L^2);

yh = conv2(M,ones(1,L)/L);
yhv = conv2(yh,ones(L,1)/L);

yv = conv2(M,ones(L,1)/L);
yvh = conv2(yv,ones(1,L)/L);

figure

subplot(2,3,1)
imagesc(M), axis image
title('M')

subplot(2,3,2)
imagesc(yav), axis image
title('yav')

subplot(2,3,3)
imagesc(yh), axis image
title('yh')

subplot(2,3,4)
imagesc(yhv), axis image
title('yhv')

subplot(2,3,5)
imagesc(yv), axis image
title('yv')

subplot(2,3,6)
imagesc(yvh), axis image
title('yvh')

% yav, yhv, and yvh are the same image.
% yh blurs horizontally and yv blurs vertically.
% The averaging filter is a low-pass FIR filter.
% It reduces rapid changes while keeping slow variations.
% It is not ideal because it causes noticeable blurring.


%% =========================
%% Part 4.4
%% =========================

Lvals = [5 9 13 17];

figure

for k = 1:4
    L = Lvals(k);
    y = conv2(M,ones(L,L)/L^2);

    subplot(2,2,k)
    imagesc(y)
    axis image
    title(['L = ' num2str(L)])
end

% Increasing L increases image blur.

H = ones(5,5)/25;
Hcascade = conv2(H,H);

disp(size(Hcascade))

% Hcascade is 9 x 9.

y1 = conv2(M,ones(5,5)/25);
y2 = conv2(y1,ones(5,5)/25);

y9 = conv2(M,ones(9,9)/81);

figure

subplot(1,2,1)
imagesc(y2)
axis image
title('Cascade of Two L=5 Filters')

subplot(1,2,2)
imagesc(y9)
axis image
title('Single L=9 Filter')

% The cascade result is not identical to the L=9 averaging filter.
% The cascade filter coefficients are not all equal.
% Applying two averaging filters produces stronger smoothing.