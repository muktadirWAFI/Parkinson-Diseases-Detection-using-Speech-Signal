function zeroCross= cal_zerocross(y)
  zeroCross = sum(abs(diff(sign(y)))) / (2 * length(y));
end
