clc;
clear all;
close all;

healthy_folder_train = "C:\Users\kafia\OneDrive\Desktop\3-1\312\PROJECT\2006038_41\my data\hc_train_splited";
% parkinson_folder_train = "C:\Users\kafia\OneDrive\Desktop\3-1\312\PROJECT\2006038_41\my data\pd_train_splited";
% 
% healthy_folder_test = "C:\Users\kafia\OneDrive\Desktop\3-1\312\PROJECT\2006038_41\my data\hc_test_splited";
% parkinson_folder_test = "C:\Users\kafia\OneDrive\Desktop\3-1\312\PROJECT\2006038_41\my data\pd_test_splited"


healthy_train_read = dir(fullfile(healthy_folder_train, '*.wav'));

shimmer_healthy_train= [];
jitter_healthy_train= [];
zeroCross_healthy_train=[];
MFCC_healthy_train= [];





for i=1: length(healthy_train_read)
     [audio, fs] = audioread(fullfile(healthy_folder_train, healthy_train_read(i).name));
%     shimmer_healthy_train(i)= cal_shimmer(audio, fs);
%     jitter_healthy_train(i)= cal_jitter(audio, fs);
%     zeroCross_healthy_train(i)= cal_zerocross(audio);
%     MFCC_healthy_train= mfcc(audio, fs);
%     no_col= size(MFCC_healthy_train, 2);


%     Centroid_hel_tr = spectralCentroid(audio,fs);
%     centroid_hel_tr(i,1) = mean(Centroid_hel_tr);


%     Spread = spectralSpread(audio,fs);
%     spread(i,1) = mean(Spread);

%     Skewness = spectralSkewness(audio,fs);
%     skewness(i,1) = mean(Skewness);

%     Kurtosis = spectralKurtosis(audio,fs);  
%     kurtosis(i,1) = mean(Kurtosis);

%     Entropy = spectralEntropy(audio,fs);
%     entropy(i,1) = mean(Entropy);

%     Flatness = spectralFlatness(audio,fs);
%     flatness(i,1) = mean(Flatness);

%     Crest = spectralCrest(audio,fs);
%     crest(i,1) = mean(Crest);
%     i
end

% shimmer_healthy_train = shimmer_healthy_train';
% jitter_healthy_train = jitter_healthy_train';
% zeroCross_healthy_train = zeroCross_healthy_train';
% 
% 
patient_train_read =dir(fullfile(parkinson_folder_train, '*.wav'));
% 
% shimmer_patient_train= [];
% jitter_patient_train= [];
% zeroCross_patient_train=[];
% MFCC_patient_train= [];


for i=1: length(patient_train_read)
    [audio, fs] = audioread(fullfile(parkinson_folder_train, patient_train_read(i).name));
%     shimmer_patient_train(i)= cal_shimmer(audio, fs);
%     jitter_patient_train(i)= cal_jitter(audio, fs);
%     zeroCross_patient_train(i)= cal_zerocross(audio);
% 
%     MFCC_patient_train= mfcc(audio, fs);
%     no_col_p= size(MFCC_patient_train, 2);

%     Centroid_pt_tr = spectralCentroid(audio,fs);
%     centroid_pt_tr(i,1) = mean(Centroid_pt_tr);

%     Spread = spectralSpread(audio,fs);
%     spread(i,1) = mean(Spread);

%     Skewness = spectralSkewness(audio,fs);
%     skewness(i,1) = mean(Skewness);

%     Kurtosis = spectralKurtosis(audio,fs);  
%     kurtosis(i,1) = mean(Kurtosis);

%     Entropy = spectralEntropy(audio,fs);
%     entropy(i,1) = mean(Entropy);

%     Flatness = spectralFlatness(audio,fs);
%     flatness(i,1) = mean(Flatness);

%     Crest = spectralCrest(audio,fs);
%     crest(i,1) = mean(Crest);
%     i



end
% 
% shimmer_patient_train = shimmer_patient_train';
% jitter_patient_train = jitter_patient_train';
% zeroCross_patient_train = zeroCross_patient_train';
% 
healthy_test_read =dir(fullfile(healthy_folder_test, '*.wav'));

% shimmer_healthy_test = [];
% jitter_healthy_test= [];
% zeroCross_healthy_test=[];
% MFCC_healthy_test= [];


for i=1: length(healthy_test_read)
    [audio, fs] = audioread(fullfile(healthy_folder_test, healthy_test_read(i).name));
%     audio= do_filter(audio,fs);
%     shimmer_healthy_test(i)= cal_shimmer(audio, fs);
%     jitter_healthy_test(i)= cal_jitter(audio, fs);
%     zeroCross_healthy_test(i)= cal_zerocross(audio);
% 
%     MFCC_healthy_test= mfcc(audio, fs);
%     no_col_p= size(MFCC_healthy_test, 2);


%     Centroid_hel_te = spectralCentroid(audio,fs);
%     centroid_hel_te(i,1) = mean(Centroid_hel_te);


%     Spread = spectralSpread(audio,fs);
%     spread(i,1) = mean(Spread);

%     Skewness = spectralSkewness(audio,fs);
%     skewness(i,1) = mean(Skewness);

%     Kurtosis = spectralKurtosis(audio,fs);  
%     kurtosis(i,1) = mean(Kurtosis);

%     Entropy = spectralEntropy(audio,fs);
%     entropy(i,1) = mean(Entropy);

%     Flatness = spectralFlatness(audio,fs);
%     flatness(i,1) = mean(Flatness);

%     Crest = spectralCrest(audio,fs);
%     crest(i,1) = mean(Crest);
%     i




end
% 
% shimmer_healthy_test = shimmer_healthy_test';
% jitter_healthy_test = jitter_healthy_test';
% zeroCross_healthy_test = zeroCross_healthy_test';
% 
% 
patient_test_read = dir(fullfile(parkinson_folder_test, '*.wav'));
% shimmer_patient_test= [];
% jitter_patient_test= [];
% zeroCross_patient_test=[];
% MFCC_patient_test= [];


for i=1: length(patient_test_read)
    [audio, fs] = audioread(fullfile(parkinson_folder_test, patient_test_read(i).name));
%     audio= do_filter(audio,fs);
%     shimmer_patient_test(i)= cal_shimmer(audio, fs);
%     jitter_patient_test(i)= cal_jitter(audio, fs);
%     zeroCross_patient_test(i)= cal_zerocross(audio);
%     MFCC_patient_test= mfcc(audio, fs);
%     no_col= size(MFCC_patient_test, 2);


%     Centroid_pt_te = spectralCentroid(audio,fs);
%     centroid_pt_te(i,1) = mean(Centroid_pt_te);

%     Spread = spectralSpread(audio,fs);
%     spread(i,1) = mean(Spread);

%     Skewness = spectralSkewness(audio,fs);
%     skewness(i,1) = mean(Skewness);

%     Kurtosis = spectralKurtosis(audio,fs);  
%     kurtosis(i,1) = mean(Kurtosis);
%     i

%     Entropy = spectralEntropy(audio,fs);
%     entropy(i,1) = mean(Entropy);


%     Flatness = spectralFlatness(audio,fs);
%     flatness(i,1) = mean(Flatness);\


%     Crest = spectralCrest(audio,fs);
%     crest(i,1) = mean(Crest);
%     i

end
% 
% shimmer_patient_test = shimmer_patient_test';
% jitter_patient_test = jitter_patient_test';
% zeroCross_patient_test = zeroCross_patient_test';
% 
% 
% 
% 
% 
