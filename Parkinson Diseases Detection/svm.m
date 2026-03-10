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

splitRatio = 0.75;
splitIndex = round(splitRatio * length(y));

trainData = shuffledData(1:splitIndex, :); trainData = trainData(:,1:end-1);
trainLabels = shuffledLabels(1:splitIndex);

testData = shuffledData(splitIndex+1:end, :);  testData = testData(:,1:end-1);

testLabels = shuffledLabels(splitIndex+1:end);

% Train the SVM model
svm_model = fitcsvm(trainData, trainLabels, 'KernelFunction', 'linear');

% Make predictions on the test set
predictions = predict(svm_model, testData);

% Evaluate the model
accuracy = sum(predictions == testLabels) / numel(testLabels);
fprintf('Accuracy: %.2f%%\n', accuracy * 100);



% Confusion matrix
confMat = confusionmat(testLabels, predictions);
disp('Confusion Matrix:');
disp(confMat);

figure;
heatmap(confMat, 'Colormap', parula, 'ColorbarVisible', 'on', 'XLabel', 'Predicted', 'YLabel', 'True', 'FontSize', 12);
title('Confusion Matrix');

% Visualize box plots for each feature by class
% figure;
% for i = 1:size(X, 2)
%     subplot(4, 5, i); % Adjust subplot dimensions accordingly
%     boxplot(X(:, i), y);
%     xlabel('Class');
%     ylabel(['Feature ' num2str(i)]);
%     title(['Feature ' num2str(i) ' by Class']);
% end 
%found in paper this kind of plot

% Scatter plot for the first two features



