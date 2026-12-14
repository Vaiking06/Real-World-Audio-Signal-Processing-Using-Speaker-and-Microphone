function y = siren(Fs)
    t1 = 0:1/Fs:1.5;
    f1 = 500 + 500*(t1.^2);
    f2 = 3850*exp(-0.5*t1);
    y = [sawtooth(2*pi*f1.*t1), sawtooth(2*pi*f2.*t1)];
    y = [y,y];
end

function y = trumpet(T,f,Fs)
    t = 0:1/Fs:T;
    contri = [788, 1660.18, 986.7, 1151.58, 1045.49, 1197.07, 586.543, 453.175, 208.018, 180.615, 227.252, 231.158, 135.066, 91.9422, 167.586, 160.578, 138.957, 77.47, 85.7421, 43.066, 80.484, 74.477, 99.59, 88.772, 60.82, 39.79, 57.62, 45.38, 32.62, 29.24, 33.623];
    y = zeros(1, length(t));
    for i=1:31
        y = y + contri(i) * 0.0005 * sin (2*pi*i*f*t);
    end
    y = 0.353 * (y.*bartlett(length(y)).');
end

function y = mahaan(T,f,Fs)
    t = 0:1/Fs:T;
    y = zeros(1,length(t));
    contri1 = [1566.924, 943.039, 432.309, 336.491, 0, 1014.3, 51.089, 322.723, 60.752, 283.154, 45.646, 468.5, 24.15, 151.284, 23.9907, 224.392];
    for i = 1:16
        y = y + contri1(i)*sin(pi*i*f*t);
    end
    contri2 = [128.628, 169.432, 174.653, 172.278, 104.967, 113.141, 63.7484, 142.507, 25.0924, 97.6686, 19.4673, 99.3772, 60.6969, 155.248, 49.8771, 141.286, 120.24, 99.72, 50.372, 120.92, 16.4132, 52.0079, 11.0152, 70.8089, 9.426, 29.605, 6.37, 54.44, 0, 15.0808, 0, 63.7638, 0, 36.973, 0, 68.813, 0, 39.779, 0, 68.436, 0, 78.8407, 0, 27.991, 0, 31.989, 0, 19.944, 0, 13.005, 0, 10.054, 0, 3.96, 0, 13.95, 0, 5.502, 0, 9.94, 0, 2.73, 0, 7.54, 0, 3.56, 0, 6.22, 0, 0, 0, 3.98];
    for i = 1:72
        y = y + contri2(i)*sin(2*pi*(i+8)*f*t);
    end
    y = 0.61* ((y * 0.0005).*exp(-2*t));
end

function y = samsung(T,f,Fs)
    t = 0:1/Fs:T;
    y = 1314.11*sin(2*pi*f*t);
    y = y + 676.623*sin(2*pi*4*f*t);
    y = y + 23.7942*sin(2*pi*14.5*f*t);
    y = y + 56.3938*sin(2*pi*28.5*f*t);
    y = 0.735 * ((y * 0.0007).*exp(-3*t));
end

function z = makeTune(Notes, tone, BPM, root, fs)
    z = zeros(1,0);
    BPM = BPM*4;
    keyset1 ={'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'};
    keyset2= {'PL', 'DL1', 'DL2', 'NL1', 'NL2','SM', 'RM1', 'RM2', 'GM1', 'GM2', 'MM1', 'MM2', 'PM', 'DM1', 'DM2', 'NM1', 'NM2', 'SU', 'RU1', 'RU2', 'GU1', 'GU2', 'MU1', 'MU2', 'PU'};
    freqs = [261.6256, 277.1826, 293.6648, 311.1270, 329.6276, 349.2282, 369.9944, 391.9954, 415.3047, 440.0000, 466.1638, 493.8833];
    positions = {-5,-4,-3,-2,-1,0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19};
    M = containers.Map(keyset1, freqs);
    pos = containers.Map(keyset2, positions);
    for i = 1:length(Notes)
        if (tone == "trump")
            y = trumpet((str2double(Notes(i,2))*60.0/BPM), M(root)*(2^(pos(Notes(i,1))/12)), fs);
            z = [z,y];
        elseif (tone == "maha")
            y = mahaan((str2double(Notes(i,2))*60.0/BPM), M(root)*(2^(pos(Notes(i,1))/12)), fs);
            z = [z,y];
        elseif (tone == "samsun")
            y = samsung((str2double(Notes(i,2))*60.0/BPM), M(root)*(2^(pos(Notes(i,1))/12)), fs);
            z = [z,y];
        end
    end
end
clear all;

Fs = 48000;
IPLnotes = ["PM" "3"; "DM1" "3"; "NM1" "2"; "DM1" "2"; "PM" "2"; "MM1" "2"; "PM" "2"; "DM1" "2"; "NM1" "1"; "DM1" "1";"PM" "12"];
MahaanNotes = ["SM" "6"; "NL2" "1"; "SM" "1"; "RM2" "6"; "SM" "1"; "RM2" "1"; "GM1" "8"; "GM1" "1"; "MM1" "1"; "PM" "2"; "RM2" "1"; "GM1" "1"; "MM1" "2"; "SM" "6"];
SamsungNotes = ["SM" "4"; "SM" "1"; "PM" "1"; "SU" "1"; "NM2" "3"; "PM" "5"; "SM" "4"; "SM" "1"; "PM" "1"; "SU" "1"; "NM2" "3"; "PM" "7"];

y1 = cos(2*pi*500*(0:1/Fs:3));
y2 = siren(48000);
y3 = makeTune(IPLnotes, "trump", 210, 'G', Fs);
y4 = makeTune(SamsungNotes, "samsun", 120, 'C', Fs);
y5 = makeTune(MahaanNotes, "maha", 65, 'D', Fs);

%audiowrite("Signal1.wav", y1, Fs);
%audiowrite("Signal2.wav", y2, Fs);
%audiowrite("Signal3.wav", y3, Fs);
%audiowrite("Signal4.wav", y4, Fs);
%audiowrite("Signal5.wav", y5, Fs);