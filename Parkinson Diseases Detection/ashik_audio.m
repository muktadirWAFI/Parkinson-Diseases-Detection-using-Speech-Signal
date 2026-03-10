clc; clear; close all;

% Set up audio recording parameters
Fs = 44100; % Sampling rate in Hz
duration = 5; % Duration of recording in seconds

% Create an audio recorder object
recorder = audiorecorder(Fs, 16, 1); % 16 bits per sample, 1 channel (mono)

% Start recording
disp('Start recording...');
recordblocking(recorder, duration); % Record for the specified duration
disp('Recording complete.');

% Get the recorded data
audioData = getaudiodata(recorder);

% Save the recorded audio to a file
filename = 'ashik_test.wav';
audiowrite(filename, audioData, Fs);

disp(['Audio saved as ' filename]);
