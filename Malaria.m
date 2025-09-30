%% MECH 484: Mini Project
% Malaria Detection Using Cell Images
% Abdullah Nabi

clear;
clc;

%% Datastores

foldername = 'H:\Users\ain001\Documents\MATLAB\Mini Project\cell_images';
filename_list = dir(foldername);

imds = imageDatastore(foldername,'IncludeSubfolders',true,'LabelSource','foldernames');
total_split = countEachLabel(imds);

%% Data Visulization

n_imgs = length(imds.Labels);
rperm = randperm(n_imgs, 20);
figure (1);
for i = 1:20

    subplot(4, 5, i);
    imshow(imread(imds.Files{rperm(i)}));
    title(sprintf('%s',imds.Labels(rperm(i))))
end

%% Training, Testing and Validation Datastore

train_ratio = 0.8;
[imdsTrain, imdsTest] = splitEachLabel(imds, train_ratio, 'randomized');

Val_ratio = 0.1;
[imdsVal, imdsTrain] = splitEachLabel(imdsTrain, Val_ratio, 'randomized');

train_split = countEachLabel(imdsTrain);
test_split = countEachLabel(imdsTest);
val_split = countEachLabel(imdsVal);

%% CNN Artitecture

% Load AlexNet
net = alexnet;
% Transfer the layers except the last 3 layers
layersTransfer = net.Layers(1:end-3);
% Clear the existing alexnet architecture
clear net;
% Define the new layers 
numClasses = numel(categories(imdsTrain.Labels));
% New layers 
layers = [
    layersTransfer
    fullyConnectedLayer(numClasses,'WeightLearnRateFactor',20,'BiasLearnRateFactor',20)
    softmaxLayer
    classificationLayer];

options = trainingOptions('adam', ...
    'MiniBatchSize',50, ...
    'MaxEpochs',10, ...
    'Shuffle','every-epoch', ...
    'InitialLearnRate',1e-4, ...
    'ValidationData',imdsVal, ...
    'ValidationFrequency',50,'ValidationPatience',4, ...
    'Verbose',false, ...
    'Plots','training-progress');

% Training the network
netTransfer=trainNetwork(imdsTrain,layers,options);

%% Predicting Test Labels 

[predicted_labels, posterior] = classify(netTransfer, imdsTest);

%% Confusion Matrix

actual_labels=imdsTest.Labels;

figure (2);
plotconfusion(actual_labels,predicted_labels)
title('Confusion Matrix: AlexNet');

%% ROC Curve

test_labels=double(nominal(imdsTest.Labels));

[fp_rate,tp_rate,T,AUC]=perfcurve(test_labels,posterior(:,1),1);
figure (3);
plot(fp_rate,tp_rate,'b-');hold on;
grid on;
xlabel('False Positive Rate');
ylabel('Detection Rate');
