clc; clear; close all;

data1 = xlsread("healthytrain.xlsx");
data2 = xlsread("healthytest.xlsx");
data3 = xlsread("patienttrain.xlsx");
data4 = xlsread("patienttest.xlsx");

X = [data1; data2; data3; data4];
y1 = zeros(size(data1, 1), 1); 
y2 = zeros(size(data2, 1), 1);
y3 = ones(size(data3, 1), 1);
y4 = zeros(size(data4, 1), 1);
y = [y1; y2; y3; y4];

data = [X, y];
X = zscore(X);
rng(1);  % Set random seed for reproducibility
shuffledIndices = randperm(size(data, 1));
shuffledData = data(shuffledIndices, :);

splitRatio = 0.75;
splitIndex = round(splitRatio * size(data, 1));

trainData = shuffledData(1:splitIndex, 1:end-1);
trainLabels = shuffledData(1:splitIndex, end);

testData = shuffledData(splitIndex+1:end, 1:end-1);
testLabels = shuffledData(splitIndex+1:end, end);

% Train the Neural Network model
hiddenLayerSize = 10;  % You can adjust the number of hidden layers as needed
net = patternnet(hiddenLayerSize);
net.trainParam.showWindow = false;  % Set to true to display training GUI

% Train the neural network
net = train(net, trainData', trainLabels');

% Make predictions on the test set
predictions = sim(net, testData');

% Convert predictions to class labels (0 or 1)
predictions = round(predictions);

% Evaluate the model
accuracy = sum(predictions == testLabels) / numel(testLabels);
fprintf('Accuracy: %.2f%%\n', accuracy * 100);

% Confusion matrix
confMat = confusionmat(testLabels, predictions);
disp('Confusion Matrix:');
disp(confMat);
