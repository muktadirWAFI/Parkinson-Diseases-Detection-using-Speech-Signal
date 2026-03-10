function shimmer = cal_shimmer(y, fs) 

 y = filter([1, -0.97], 1, y);

frameSize = 30; 
frameOverlap = 20; 


frameSize = round(frameSize * fs / 1000);
frameOverlap = round(frameOverlap * fs / 1000);

shimmerValues = [];

for i = 1:frameOverlap:(length(y) - frameSize)
    frame = y(i:i+frameSize-1);
    peakToPeak = max(frame) - min(frame);
    shimmerValues(i) =peakToPeak;
end

shimmer = mean(shimmerValues);
end