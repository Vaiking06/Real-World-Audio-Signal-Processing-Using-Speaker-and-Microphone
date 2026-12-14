function  Time_plot(Signal, Fs, heading, mul, xl, lim1, lim2)
    n = length(Signal);
    t = mul*(0:n-1)/(Fs);      
    plot(t,Signal);
    ylabel("Amplitude");
    xlabel(xl);
    ylim([lim1,lim2]);
    title(heading);
    grid;
end

function [frequencies, Frequency_signal] = FFT_plot(Signal, Fs, heading, lim1, lim2)
    n = length(Signal);
    Frequency_signal = abs(fftshift(fft(Signal)));
    frequencies = (-n/2:n/2-1)*(Fs/n);
    plot(frequencies, Frequency_signal);
    xlabel("Frequency (Hz)");
    ylabel("Frequency Contribution");
    xlim([lim1,lim2]);
    title(heading);
    grid;
end

function TimeFrequency(signal, Fs, nFFT, overlap, heading, yl1, yl2)
    nTFrames = floor(length(signal)/nFFT);
    timeFreq = zeros(nFFT, nTFrames);
    for i=1:nTFrames
        timeFreq(:,i) = abs(fftshift(fft(signal((i-1)*nFFT+1: i*nFFT),nFFT)));
    end
    fk = (-nFFT/2:nFFT/2-1)*(Fs/nFFT);
    ovlap = round(overlap*nFFT);
    non_ovlap = nFFT - ovlap;
    nTFrames = floor(length(signal)/non_ovlap)-9;
    t2 = 1:nTFrames;
    timeFnew = zeros(nFFT, nTFrames);
    for i=1:nTFrames
        timeFnew(:,i) = abs(fftshift(fft(signal((i-1)*non_ovlap+1:(i-1)*non_ovlap+nFFT).*hann(nFFT).',nFFT)));
    end
    t2 = 0.1*t2 * nFFT/Fs;
    imagesc(t2, fk, timeFnew);
    ylabel("Frequency (Hz)");
    xlabel("Time(s)");
    title(heading);
    ylim([yl1,yl2]);
    grid;
end

subplot(2,2,1);
Time_plot(y1, Fs, "Signal1: Time Domain Overall", 1, "Time (secs)", -1, 1);
subplot(2,2,2);
Time_plot(y1(1:481), Fs, "Signal1: Time Domain Partial", 1000, "Times (ms)", -1, 1);
subplot(2,2,3);
TimeFrequency(y1, Fs, 256, 0.9, "Signal1: Time-Frequency Analysis", -4000, 4000);
subplot(2,2,4);
FFT_plot(y1, Fs, "Signal1: Frequency Domain", -2000, 2000);

figure;
subplot(2,2,1);
Time_plot(y2, Fs, "Signal2: Time Domain Overall", 1, "Time (secs)", -1, 1);
subplot(2,2,2);
Time_plot(y2(1:481), Fs, "Signal2: Time Domain Partial", 1000, "Time (ms)", -1, 1);
subplot(2,2,3);
TimeFrequency(y2, Fs, 256, 0.9, "Signal2: Time-Frequency Analysis", -15000, 15000);
subplot(2,2,4);
FFT_plot(y2, Fs, "Signal2: Frequency Domain", -25000, 25000);

figure;
subplot(2,2,1);
Time_plot(y3, Fs, "Signal3: Time Domain Overall", 1, "Time (secs)", -1, 1);
subplot(2,2,2);
Time_plot(y3(14055:14295), Fs, "Signal3: Time Domain Partial", 1000, "Time (ms)", -1, 1);
subplot(2,2,3);
TimeFrequency(y3, Fs, 256, 0.9, "Signal3: Time-Frequency Analysis", -20000, 20000);
subplot(2,2,4);
FFT_plot(y3, Fs, "Signal3: Frequency Domain", -25000, 25000);

figure;
subplot(2,2,1);
Time_plot(y4, Fs, "Signal4: Time Domain Overall", 1, "Time (secs)", -1, 1);
subplot(2,2,2);
Time_plot(y4(1035:1803), Fs, "Signal4: Time Domain Partial", 1000, "Time (ms)", -1, 1);
subplot(2,2,3);
TimeFrequency(y4, Fs, 256, 0.9, "Signal4: Time-Frequency Analysis", -10000, 10000);
subplot(2,2,4);
FFT_plot(y4, Fs, "Signal4: Frequency Domain", -20000, 20000);

figure;
subplot(2,2,1);
Time_plot(y5, Fs, "Signal5: Time Domain Overall", 1, "Time (secs)", -1, 1);
subplot(2,2,2);
Time_plot(y5(955:1675), Fs, "Signal5: Time Domain Partial", 1000, "Time (ms)", -1, 1);
subplot(2,2,3);
TimeFrequency(y5, Fs, 256, 0.9, "Signal5: Time-Frequency Analysis", -23000, 23000);
subplot(2,2,4);
FFT_plot(y5, Fs, "Signal5: Frequency Domain", -30000, 30000);