clc;
clear;
close all;

folder = 'faces/';
files = dir(fullfile(folder, '*.jpg'));

numImages = length(files);

for i = 1:numImages
    img = imread(fullfile(folder, files(i).name));

    if size(img,3) == 3
        img = rgb2gray(img);
    end

    img = imresize(img, [100 100]);

    img = double(img);

    faceVector = img(:);

    faces(:,i) = faceVector;
end


meanFace = mean(faces, 2);


A = faces - meanFace;
[U,S,V] = svd(A);


figure;
for i = 1:9
    subplot(3,3,i);
    ef = reshape(U(:,i),[100 100]);
    imshow(mat2gray(ef));
    title(['Eigenface ',num2str(i)]);
end
figure;
for i = 1:9

    subplot(3,3,i);

    ef = reshape(U(:, end-9900+i), [100 100]);

    imshow(mat2gray(ef));

    title(['Eigenface ', num2str(size(U,2)-9900+i)])
end
k = 20;

Uk = U(:,1:k);
trainWeights = Uk' * A;
test = imread('test.jpg');

if size(test,3) == 3
    test = rgb2gray(test);
end

testim = imresize(test,[100 100]);

test = double(testim);

testVec = test(:);
testNorm = testVec - meanFace;
testWeights = Uk' * testNorm;
for i = 1:numImages
    distances(i) = norm(testWeights - trainWeights(:,i));
end

[minDist,index] = min(distances);
matched = reshape(faces(:,index),[100 100]);

figure;
subplot(1,2,1);
imshow(uint8(test));
title('Test Image');
subplot(1,2,2);
imshow(uint8(matched));
title('Closest Match');
reconstructed = meanFace + Uk * testWeights;

imgRecon = reshape(reconstructed,[100 100]);

figure;
imshow(uint8(imgRecon));
title('Reconstructed Face');