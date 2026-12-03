%4.1 A
pix = ones(256,1)*cos(2*pi*(0:255)/32);

figure
imagesc(pix)
colormap(gray)
axis image
colorbar

%the cosine has a period of 32 pixels, meaning one
% complete black-to-white-to-black cycle occurs every
% 32 columns. Since the image is 256 pixels wide, 
% the number of cycles is 256/32 = 8. Therefore, 
% there are 8 black bands across the image. Decreasing
% the period creates more bands, while increasing thet
% period creates fewer bands.

%4.1b
%The cosine values range from -1 to +1. The maximum 
% value (+1) is displayed as white, the minimum value
% (-1) is displayed as black, and values near 0 are 
% displayed as shades of gray. Larger values appear 
% brighter, while smaller values appear darker.



%4.2A
n = 0:255;

wd4 = 2*pi*4/32;
wd12 = 2*pi*12/32;

xpix4 = ones(256,1)*cos(wd4*n);
xpix12 = ones(256,1)*cos(wd12*n);

figure
imagesc(xpix4)
colormap(gray)
axis image

figure
imagesc(xpix12)
colormap(gray)
axis image

%The image generated with wd = 2*pi*12/32 has
% a higher spatial frequency than the image 
% generated with wd = 2*pi*4/32. A higher spatial
% frequency means more cycles occur within the 
% same image width, so the bands are closer together
% and the horizontal period is shorter.

%4.2B

xpix4_ds = xpix4(:,1:2:end);
xpix12_ds = xpix12(:,1:2:end);

figure
imagesc(xpix4_ds)
colormap(gray)
axis image

figure
imagesc(xpix12_ds)
colormap(gray)
axis image

%Sub plots
figure

subplot(2,2,1)
imagesc(xpix4)
colormap(gray)
axis image
title('\omega_d = 2\pi(4)/32')

subplot(2,2,2)
imagesc(xpix12)
colormap(gray)
axis image
title('\omega_d = 2\pi(12)/32')

subplot(2,2,3)
imagesc(xpix4_ds)
colormap(gray)
axis image
title('Downsampled xpix4')

subplot(2,2,4)
imagesc(xpix12_ds)
colormap(gray)
axis image
title('Downsampled xpix12')
%Downsampling by 2 reduces the sampling rate and
% causes aliasing. The higher-frequency image folds
% into a lower-frequency image after downsampling. 
% As a result, the aliased version of xpix12 has the 
% same apparent spatial frequency as xpix4, causing 
% the two downsampled images to look identical.




%4.3 A
ww = imread('lighthouse.png');

size(ww)

figure
imshow(ww)

wp = ww(1:2:end,1:2:end,:);

size(wp)

figure
imshow(wp)

%The aliasing is most visible in the railing and
% other closely spaced repeating details. These 
% features contain high spatial frequencies because
% the spacing between adjacent lines is very small.
% After down-sampling, the lines are no longer 
% sampled densely enough, causing them to appear 
% jagged or to form new patterns. The aliasing 
% occurs because the high spatial frequencies exceed
% the new Nyquist limit after down-sampling and fold
% into lower frequencies, creating distortions in the
% image.




%4.4
img = imread('ryanmcguire-man-362150_1920.jpg');

if size(img,3) == 3
    img = rgb2gray(img);
end

figure
imshow(img)
title('Original Image')

img_ds = img(1:3:end,1:3:end);

figure
imshow(img_ds)
title('Downsampled by 3')
% Check sizes
size(img)
size(img_ds)

%Aliasing is most noticeable in the pants, the car
% fender, the shelves, and the bags on the right 
% side of the image. After down-sampling by a factor
% of three, these regions appear less smooth and exhibit
% false textures and distortions that were not present
% in the original image. Fine details in these areas 
% become jagged and some patterns appear to change 
% shape or frequency.

%The aliasing occurs because these regions contain high
% spatial frequencies. The fabric texture in the pants,
% the reflections and edges on the car fender, the 
% closely spaced items on the shelves, and the folds
% and wrinkles in the bags all contain rapid variations
% in intensity. When the image is down-sampled by a 
% factor of three, the sampling rate is reduced and 
% the new Nyquist frequency becomes lower. Spatial 
% frequencies above the new Nyquist limit cannot be 
% represented correctly and fold into lower frequencies,
% producing the visible aliasing artifacts.

%Other regions of the image, such as large smooth surfaces
% on the walls and ceiling, contain primarily low spatial
% frequencies and therefore show little or no noticeable
% aliasing after down-sampling.