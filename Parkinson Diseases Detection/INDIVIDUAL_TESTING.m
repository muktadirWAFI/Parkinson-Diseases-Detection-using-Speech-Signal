% clc; clear; close all;
% 
% 
% Fs = 44100; % Sampling rate in Hz
% duration = 5; % Duration of recording in seconds
% 
% recorder = audiorecorder(Fs, 16, 1); 
% 
% % Start recording
% disp('Start recording...');
% recordblocking(recorder, duration); % Record for the specified duration
% disp('Recording complete.');
% 
% % Get the recorded data
% audioData = getaudiodata(recorder);
% 
% % Save the recorded audio to a file
% filename = 'INDI_TEST.wav';
% audiowrite(filename, audioData, Fs);


test_audio = "C:\Users\kafia\OneDrive\Desktop\3-1\312\PROJECT\2006038_41\Final\testing";

test_auido_read = dir(fullfile(test_audio, '*.wav'));

shimmer_healthy_train= [];
jitter_healthy_train= [];
zeroCross_healthy_train=[];
MFCC_healthy_train= [];



for i=1: length(test_auido_read)
    [audio, fs] = audioread(fullfile(test_audio, test_auido_read(i).name));

    shimmer(i)= cal_shimmer(audio, fs);

    jitter(i)= cal_jitter(audio, fs);

    zeroCross(i)= cal_zerocross(audio);

    MFCC = mfcc(audio, fs);

    no_col= size(MFCC, 2);
    
    for j=1: no_col
        mean_mfcc(i,j)= mean(MFCC(:,j));
    end

    Centroid = spectralCentroid(audio,fs);
    centroid(i,1) = mean(Centroid);

    Spread = spectralSpread(audio,fs);
    spread(i,1) = mean(Spread);

    Skewness = spectralSkewness(audio,fs);
    skewness(i,1) = mean(Skewness);

    Kurtosis = spectralKurtosis(audio,fs);  
    kurtosis(i,1) = mean(Kurtosis);

    Entropy = spectralEntropy(audio,fs);
    entropy(i,1) = mean(Entropy);

    Flatness = spectralFlatness(audio,fs);
    flatness(i,1) = mean(Flatness);

    Crest = spectralCrest(audio,fs);
    crest(i,1) = mean(Crest);
end

xlswrite("features_individual.xlsx",{'MFCC1','MFCC2','MFCC3','MFCC4','MFCC5','MFCC6','MFCC7'...
    'MFCC8','MFCC9','MFCC10','MFCC11','MFCC12','MFCC13','MFCC14','Jitter'...
    ,'Shimmer','Zero-Crossing','Centroid','Spread','Skewness','Kurtosis','Entropy','Flatness','Crest'},'Sheet1','A2')
dataind = [mean_mfcc jitter shimmer zeroCross centroid spread skewness kurtosis entropy ...
    flatness crest];
xlswrite("features_individual.xlsx",dataind,'Sheet1','A3');

data_indi = xlsread("features_individual.xlsx");
data_indi = zscore(data_indi); 


data1 = xlsread("healthytrain.xlsx");
data2 = xlsread("healthytest.xlsx");
data3 = xlsread("patienttrain.xlsx");
data4 = xlsread("patienttest.xlsx");

X = [data1;data2;data3;data4];
y1 = zeros(1,length(data1)); y2 = zeros(1,length(data2));
y3 = ones(1,length(data3)); y4 = ones(1,length(data4));
y = [y1 y2 y3 y4]';
X = zscore(X) %z-score normalisation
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

[cost weight bias] = graddes(trainData, trainLabels);

p_train = double(sigmoid(trainData*weight + bias) >= thresh);

p_test = double(sigmoid(data_indi*weight + bias) >= thresh);