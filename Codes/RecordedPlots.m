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

y1 = audioread("Signal1.wav").';
y2 = audioread("Signal2.wav").';
y3 = audioread("Signal3.wav").';
y4 = audioread("Signal4.wav").';
y5 = audioread("Signal5.wav").';

y13 = audioread("Signal1_3m.wav").';
y23 = audioread("Signal2_3m.wav").';
y33 = audioread("Signal3_3m.wav").';
y43 = audioread("Signal4_3m.wav").';
y53 = audioread("Signal5_3m.wav").';

y15 = audioread("Signal1_5m.wav").';
y25 = audioread("Signal2_5m.wav").';
y35 = audioread("Signal3_5m.wav").';
y45 = audioread("Signal4_5m.wav").';
y55 = audioread("Signal5_5m.wav").';

y17 = audioread("Signal1_7m.wav").';
y27 = audioread("Signal2_7m.wav").';
y37 = audioread("Signal3_7m.wav").';
y47 = audioread("Signal4_7m.wav").';
y57 = audioread("Signal5_7m.wav").';


Fs = 48000;
subplot(4,2,1);
Time_plot(y1, Fs, "Original Signal1: Time Domain Overall", 1, "Time (secs)", -1.34, 1.34);
subplot(4,2,3);
Time_plot(y13, Fs, "Signal1 at 3m: Time Domain Overall", 1, "Time (secs)", -0.14, 0.14);
subplot(4,2,5);
Time_plot(y15, Fs, "Signal1 at 5m: Time Domain Overall", 1, "Time (secs)", -0.06, 0.06);
subplot(4,2,7);
Time_plot(y17, Fs, "Signal1 at 7m: Time Domain Overall", 1, "Time (secs)", -0.03, 0.03);
subplot(4,2,2);
Time_plot(y1(87889:88368), Fs, "Original Signal1: Time Domain Partial", 1000, "Time (ms)", -1.34, 1.34);
subplot(4,2,4);
Time_plot(y13(87951:88430), Fs, "Signal1 at 3m: Time Domain Partial", 1000, "Time (ms)", -0.1, 0.1);
subplot(4,2,6);
Time_plot(y15(87891:88370), Fs, "Signal1 at 5m: Time Domain Partial", 1000, "Time (ms)", -0.05, 0.05);
subplot(4,2,8);
Time_plot(y17(87921:88400), Fs, "Signal1 at 7m: Time Domain Partial", 1000, "Time (ms)", -0.02, 0.02);


figure;
subplot(4,2,1);
Time_plot(y2, Fs, "Original Signal2: Time Domain Overall", 1, "Time (secs)", -1.34, 1.34);
subplot(4,2,3);
Time_plot(y23, Fs, "Signal2 at 3m: Time Domain Overall", 1, "Time (secs)", -0.17, 0.17);
subplot(4,2,5);
Time_plot(y25, Fs, "Signal2 at 5m: Time Domain Overall", 1, "Time (secs)", -0.09, 0.09);
subplot(4,2,7);
Time_plot(y27, Fs, "Signal2 at 7m: Time Domain Overall", 1, "Time (secs)", -0.06, 0.06);
subplot(4,2,2);
Time_plot(y2(156818:157202), Fs, "Original Signal2: Time Domain Partial", 1000, "Time (ms)", -1.34, 1.34);
subplot(4,2,4);
Time_plot(y23(156850:157234), Fs, "Signal2 at 3m: Time Domain Partial", 1000, "Time (ms)", -0.13, 0.13);
subplot(4,2,6);
Time_plot(y25(156852:157232), Fs, "Signal2 at 5m: Time Domain Partial", 1000, "Time (ms)", -0.06, 0.06);
subplot(4,2,8);
Time_plot(y27(156794:157178), Fs, "Signal2 at 7m: Time Domain Partial", 1000, "Time (ms)", -0.035, 0.035);

figure;
subplot(4,2,1);
Time_plot(y3, Fs, "Original Signal3: Time Domain Overall", 1, "Time (secs)", -1.34, 1.34);
subplot(4,2,3);
Time_plot(y33, Fs, "Signal3 at 3m: Time Domain Overall", 1, "Time (secs)", -0.09, 0.09);
subplot(4,2,5);
Time_plot(y35, Fs, "Signal3 at 5m: Time Domain Overall", 1, "Time (secs)", -0.04, 0.04);
subplot(4,2,7);
Time_plot(y37, Fs, "Signal3 at 7m: Time Domain Overall", 1, "Time (secs)", -0.05, 0.05);
subplot(4,2,2);
Time_plot(y3(88328:88664), Fs, "Original Signal3: Time Domain Partial", 1000, "Time (ms)", -1, 1);
subplot(4,2,4);
Time_plot(y33(88323:88659), Fs, "Signal3 at 3m: Time Domain Partial", 1000, "Time (ms)", -0.09, 0.09);
subplot(4,2,6);
Time_plot(y35(88376:88712), Fs, "Signal3 at 5m: Time Domain Partial", 1000, "Time (ms)", -0.04, 0.04);
subplot(4,2,8);
Time_plot(y37(88378:88714), Fs, "Signal3 at 7m: Time Domain Partial", 1000, "Time (ms)", -0.05, 0.05);

figure;
subplot(4,2,1);
Time_plot(y4, Fs, "Original Signal4: Time Domain Overall", 1, "Time (secs)", -1.34, 1.34);
subplot(4,2,3);
Time_plot(y43, Fs, "Signal4 at 3m: Time Domain Overall", 1, "Time (secs)", -0.11, 0.11);
subplot(4,2,5);
Time_plot(y45, Fs, "Signal4 at 5m: Time Domain Overall", 1, "Time (secs)", -0.06, 0.06);
subplot(4,2,7);
Time_plot(y47, Fs, "Signal4 at 7m: Time Domain Overall", 1, "Time (secs)", -0.04, 0.04);
subplot(4,2,2);
Time_plot(y4(144035:144419), Fs, "Original Signal4: Time Domain Partial", 1000, "Time (ms)", -0.5, 0.5);
subplot(4,2,4);
Time_plot(y43(143990:144374), Fs, "Signal4 at 3m: Time Domain Partial", 1000, "Time (ms)", -0.07, 0.07);
subplot(4,2,6);
Time_plot(y45(143840:144224), Fs, "Signal4 at 5m: Time Domain Partial", 1000, "Time (ms)", -0.01, 0.01);
subplot(4,2,8);
Time_plot(y47(144160:144544), Fs, "Signal4 at 7m: Time Domain Partial", 1000, "Time (ms)", -0.009, 0.009);

figure;
subplot(4,2,1);
Time_plot(y5, Fs, "Original Signal5: Time Domain Overall", 1, "Time (secs)", -1.34, 1.34);
subplot(4,2,3);
Time_plot(y53, Fs, "Signal5 at 3m: Time Domain Overall", 1, "Time (secs)", -0.14, 0.14);
subplot(4,2,5);
Time_plot(y55, Fs, "Signal5 at 5m: Time Domain Overall", 1, "Time (secs)", -0.06, 0.06);
subplot(4,2,7);
Time_plot(y57, Fs, "Signal5 at 7m: Time Domain Overall", 1, "Time (secs)", -0.04, 0.04);
subplot(4,2,2);
Time_plot(y5(182432:183296), Fs, "Original Signal5: Time Domain Partial", 1000, "Time (ms)", -1, 1);
subplot(4,2,4);
Time_plot(y53(182338:183202), Fs, "Signal5 at 3m: Time Domain Partial", 1000, "Time (ms)", -0.1, 0.1);
subplot(4,2,6);
Time_plot(y55(182524:183388), Fs, "Signal5 at 5m: Time Domain Partial", 1000, "Time (ms)", -0.04, 0.04);
subplot(4,2,8);
Time_plot(y57(182405:183269), Fs, "Signal5 at 7m: Time Domain Partial", 1000, "Time (ms)", -0.02, 0.02);

figure;
subplot(4,2,1);
TimeFrequency(y1, Fs, 256, 0.9, "Original Signal1: Time-Frequency Analysis", -4000, 4000);
subplot(4,2,3);
TimeFrequency(y13, Fs, 256, 0.9, "Signal1 at 3m: Time-Frequency Analysis", -4000, 4000);
subplot(4,2,5);
TimeFrequency(y15, Fs, 256, 0.9, "Signal1 at 5m: Time-Frequency Analysis", -4000, 4000);
subplot(4,2,7);
TimeFrequency(y17, Fs, 256, 0.9, "Signal1 at 7m: Time-Frequency Analysis", -4000, 4000);
subplot(4,2,2);
FFT_plot(y1, Fs, "Original Signal1: Frequency Domain", -2000, 2000);
subplot(4,2,4);
FFT_plot(y13, Fs, "Signal1 at 3m: Frequency Domain", -2000, 2000);
subplot(4,2,6);
FFT_plot(y15, Fs, "Signal1 at 5m: Frequency Domain", -2000, 2000);
subplot(4,2,8);
FFT_plot(y17, Fs, "Signal1 at 7m: Frequency Domain", -2000, 2000);

figure;
subplot(4,2,1);
TimeFrequency(y2, Fs, 256, 0.9, "Original Signal2: Time-Frequency Analysis", -15000, 15000);
subplot(4,2,3);
TimeFrequency(y23, Fs, 256, 0.9, "Signal2 at 3m: Time-Frequency Analysis", -15000, 15000);
subplot(4,2,5);
TimeFrequency(y25, Fs, 256, 0.9, "Signal2 at 5m: Time-Frequency Analysis", -15000, 15000);
subplot(4,2,7);
TimeFrequency(y27, Fs, 256, 0.9, "Signal2 at 7m: Time-Frequency Analysis", -15000, 15000);
subplot(4,2,2);
FFT_plot(y2, Fs, "Original Signal2: Frequency Domain", -25000, 25000);
subplot(4,2,4);
FFT_plot(y23, Fs, "Signal2 at 3m: Frequency Domain", -25000, 25000);
subplot(4,2,6);
FFT_plot(y25, Fs, "Signal2 at 5m: Frequency Domain", -25000, 25000);
subplot(4,2,8);
FFT_plot(y27, Fs, "Signal2 at 7m: Frequency Domain", -25000, 25000);

figure;
subplot(4,2,1);
TimeFrequency(y3, Fs, 256, 0.9, "Original Signal3: Time-Frequency Analysis", -20000, 20000);
subplot(4,2,3);
TimeFrequency(y33, Fs, 256, 0.9, "Signal3 at 3m: Time-Frequency Analysis", -20000, 20000);
subplot(4,2,5);
TimeFrequency(y35, Fs, 256, 0.9, "Signal3 at 5m: Time-Frequency Analysis", -20000, 20000);
subplot(4,2,7);
TimeFrequency(y37, Fs, 256, 0.9, "Signal3 at 7m: Time-Frequency Analysis", -20000, 20000);
subplot(4,2,2);
FFT_plot(y3, Fs, "Original Signal3: Frequency Domain", -25000, 25000);
subplot(4,2,4);
FFT_plot(y33, Fs, "Signal3 at 3m: Frequency Domain", -25000, 25000);
subplot(4,2,6);
FFT_plot(y35, Fs, "Signal3 at 5m: Frequency Domain", -25000, 25000);
subplot(4,2,8);
FFT_plot(y37, Fs, "Signal3 at 7m: Frequency Domain", -25000, 25000);

figure;
subplot(4,2,1);
TimeFrequency(y4, Fs, 256, 0.9, "Original Signal4: Time-Frequency Analysis", -10000, 10000);
subplot(4,2,3);
TimeFrequency(y43, Fs, 256, 0.9, "Signal4 at 3m: Time-Frequency Analysis", -10000, 10000);
subplot(4,2,5);
TimeFrequency(y45, Fs, 256, 0.9, "Signal4 at 5m: Time-Frequency Analysis", -10000, 10000);
subplot(4,2,7);
TimeFrequency(y47, Fs, 256, 0.9, "Signal4 at 7m: Time-Frequency Analysis", -10000, 10000);
subplot(4,2,2);
FFT_plot(y4, Fs, "Original Signal4: Frequency Domain", -25000, 25000);
subplot(4,2,4);
FFT_plot(y43, Fs, "Signal4 at 3m: Frequency Domain", -25000, 25000);
subplot(4,2,6);
FFT_plot(y45, Fs, "Signal4 at 5m: Frequency Domain", -25000, 25000);
subplot(4,2,8);
FFT_plot(y47, Fs, "Signal4 at 7m: Frequency Domain", -25000, 25000);

figure;
subplot(4,2,1);
TimeFrequency(y5, Fs, 256, 0.9, "Original Signal5: Time-Frequency Analysis", -23000, 23000);
subplot(4,2,3);
TimeFrequency(y53, Fs, 256, 0.9, "Signal5 at 3m: Time-Frequency Analysis",  -23000, 23000);
subplot(4,2,5);
TimeFrequency(y55, Fs, 256, 0.9, "Signal5 at 5m: Time-Frequency Analysis", -23000, 23000);
subplot(4,2,7);
TimeFrequency(y57, Fs, 256, 0.9, "Signal5 at 7m: Time-Frequency Analysis", -23000, 23000);
subplot(4,2,2);
FFT_plot(y5, Fs, "Original Signal5: Frequency Domain", -20000, 20000);
subplot(4,2,4);
FFT_plot(y53, Fs, "Signal5 at 3m: Frequency Domain", -20000, 20000);
subplot(4,2,6);
FFT_plot(y55, Fs, "Signal5 at 5m: Frequency Domain", -20000, 20000);
subplot(4,2,8);
FFT_plot(y57, Fs, "Signal5 at 7m: Frequency Domain", -20000, 20000);
