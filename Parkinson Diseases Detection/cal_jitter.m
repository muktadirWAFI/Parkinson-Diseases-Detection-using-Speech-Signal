function jitter = cal_jitter(y, fs) 
%y = filter([1, -0.97], 1, y);
%    y= do_filter(y,fs);
frameSize = 30; %  milliseconds
frameOverlap = 20;

frameSize = round(frameSize * fs / 1000);
frameOverlap = round(frameOverlap * fs / 1000);

pitch = zeros(1, length(y));

for i = 1:frameOverlap:(length(y) - frameSize)
    frame = y(i:i+frameSize-1);
    autoCorr = xcorr(frame);
%      plot(autoCorr);
    [~, locs] = findpeaks(autoCorr(frameSize+1:end));
    
    if ~isempty(locs)
        pitch(i:i+frameSize-1) = fs / locs(1);
    end
end

pitch = pitch(pitch > 0);
for i = 2:length(pitch)
        jitterValues(i) = abs(1 / pitch(i) - 1 / pitch(i - 1));
end
jitter = mean(jitterValues);
end
