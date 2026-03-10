clc; clear; close all;

format long

data1 = xlsread("healthytrain.xlsx");
data2 = xlsread("healthytest.xlsx");
data3 = xlsread("patienttrain.xlsx");
data4 = xlsread("patienttest.xlsx");

X = [data1;data2;data3;data4];
y1 = zeros(1,length(data1)); y2 = zeros(1,length(data2));
y3 = ones(1,length(data3)); y4 = ones(1,length(data4));
y = [y1 y2 y3 y4]';
X = zscore(X); %z-score normalisation
data = [X y];

thresh = 0.5;


rng(1);  % Set random seed for reproducibility
shuffledIndices = randperm(length(y));
shuffledData = data(shuffledIndices, :);
shuffledLabels = y(shuffledIndices);

splitRatio = 0.7;
splitIndex = round(splitRatio * length(y));

trainData = shuffledData(1:splitIndex, :); trainData = trainData(:,1:end-1);
trainLabels = shuffledLabels(1:splitIndex);
train_d = [trainData trainLabels];
testData = shuffledData(splitIndex+1:end, :);  testData = testData(:,1:end-1);

testLabels = shuffledLabels(splitIndex+1:end);
test_d = [testData testLabels];
initial_theta = zeros(size(trainData,2), 1);

[cost theta bias] = graddes(trainData, trainLabels);

p_train = double(sigmoid(trainData*theta + bias) >= thresh);
fprintf('Training set accuracy: %f\n', mean(double(p_train == trainLabels)) * 100);

p_test = double(sigmoid(testData*theta + bias) >= thresh);
fprintf('Test set accuracy: %f\n', mean(double(p_test == testLabels)) * 100);

y11 = (sigmoid(trainData*theta + bias)); x11 = (trainData*theta + bias);
y12 = testLabels; x12 = testData*theta + bias;
plot(x11,y11,'o'); hold on
plot(testData*theta,y12,'*')

xlabel("wx+b"); ylabel("sigmoid(wx+b)")


% Confusion matrix
confMat = confusionmat(testLabels, p_test);
disp('Confusion Matrix:');
disp(confMat);

figure;
heatmap(confMat, 'Colormap', jet, 'ColorbarVisible', 'on', 'XLabel', 'Predicted', 'YLabel', 'True', 'FontSize', 12);
title('Confusion Matrix');