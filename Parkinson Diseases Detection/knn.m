clc; clear; close all;

format long

data1 = xlsread("healthytrain.xlsx");
data2 = xlsread("healthytest.xlsx");
data3 = xlsread("patienttrain.xlsx");
data4 = xlsread("patienttest.xlsx");

X = [data1;data2;data3;data4];
y1 = zeros(1,length(data1)); y2 = zeros(1,length(data2));
y3 = ones(1,length(data3)); y4 = zeros(1,length(data4));
y = [y1 y2 y3 y4]';

data = [X y];
X = zscore(X);
thresh = 0.5;


rng(1);  % Set random seed for reproducibility
shuffledIndices = randperm(length(y));
shuffledData = data(shuffledIndices, :);
shuffledLabels = y(shuffledIndices);

splitRatio = 0.7;
splitIndex = round(splitRatio * length(y));

trainData = shuffledData(1:splitIndex, :); trainData = trainData(:,1:end-1);
trainLabels = shuffledLabels(1:splitIndex);

testData = shuffledData(splitIndex+1:end, :);  testData = testData(:,1:end-1);

testLabels = shuffledLabels(splitIndex+1:end);

% Train the kNN model
knn_model = fitcknn(trainData, trainLabels, 'NumNeighbors', 3);  % You can adjust 'NumNeighbors' as needed

% Make predictions on the test set
predictions = predict(knn_model, testData);

% Evaluate the model
accuracy = sum(predictions == testLabels) / numel(testLabels);
fprintf('Accuracy: %.2f%%\n', accuracy * 100);

% Confusion matrix
confMat = confusionmat(testLabels, predictions);
disp('Confusion Matrix:');
disp(confMat);

figure;
heatmap(confMat, ...
    'XLabel', 'Predicted Label', ...
    'YLabel', 'True Label', ...
    'Title', 'Confusion Matrix');

