%% MECH 484: Mini Project
% Malaria Detection Using Cell Images
% Pre-processing to highlight important visual features
% Abdullah Nabi

clear;
clc;

%% Feature Highlighting

% For Parasitized Dataset
foldername = 'H:\Users\ain001\Documents\MATLAB\Mini Project\archive\RParasitized';
filename_list = dir(fullfile(foldername, '*.png'));

for j = 1:length(filename_list)
    img_path = fullfile(foldername, filename_list(j).name);
    img = imread(img_path);
    
    % apply color constancy technique
    img = im2double(img);
    img_r = img(:, :, 1);
    img_g = img(:, :, 2);
    img_b = img(:, :, 3);
    mean_rgb = mean([mean2(img_r), mean2(img_g), mean2(img_b)]);
    img_out = cat(3, img_r*(mean_rgb/mean2(img_r)), img_g*(mean_rgb/mean2(img_g)), img_b*(mean_rgb/mean2(img_b)));
    
    % resize the image
    img_out = imresize(img_out, [227 227]);
    foldername1 = 'H:\Users\ain001\Documents\MATLAB\Mini Project\cell_images\Parasitized';
    filename_list1 = dir(fullfile(foldername1, '*.png'));
    img_path = fullfile(foldername1, filename_list(j).name);

    % save the filtered image
    [~, name, ext] = fileparts(img_path);
    img_out_path = fullfile(foldername1, [name '_filtered' ext]);
    imwrite(img_out, img_out_path);
end

% For Uninfected Dataset
foldername2 = 'H:\Users\ain001\Documents\MATLAB\Mini Project\archive\RUninfected';
filename_list2 = dir(fullfile(foldername2, '*.png'));

for j = 1:length(filename_list2)
    img_path1 = fullfile(foldername2, filename_list2(j).name);
    img1 = imread(img_path1);
    
    img1 = im2double(img1);
    img_r1 = img1(:, :, 1);
    img_g1 = img1(:, :, 2);
    img_b1 = img1(:, :, 3);
    mean_rgb1 = mean([mean2(img_r1), mean2(img_g1), mean2(img_b1)]);
    img_out1 = cat(3, img_r1*(mean_rgb1/mean2(img_r1)), img_g1*(mean_rgb1/mean2(img_g1)), img_b1*(mean_rgb1/mean2(img_b1)));
    
    img_out1 = imresize(img_out1, [227 227]);
    foldername3 = 'H:\Users\ain001\Documents\MATLAB\Mini Project\cell_images\Uninfected1';
    filename_list4 = dir(fullfile(foldername3, '*.png'));
    img_path1 = fullfile(foldername3, filename_list2(j).name);

    [~, name, ext] = fileparts(img_path1);
    img_out_path1 = fullfile(foldername3, [name '_filtered' ext]);
    imwrite(img_out1, img_out_path1);
end