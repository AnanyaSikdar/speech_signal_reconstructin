%% Speech Signal Reconstruction using Multi-Band Envelope Modulation
% Self Project | Jan '25
% Author: Ananya Sikdar

clear; close all; clc;

%% Load Speech Signal
% Use your own WAV file, e.g., 'speech.wav'
[x, Fs] = audioread('speech.wav');
x = x(:,1); % if stereo, take one channel
x = x / max(abs(x)); % normalization

t = (0:length(x)-1)/Fs;

%% Parameters
numBands = 4;          % Number of bands
order = 4;             % Butterworth filter order
Nfft = 1024;           % FFT points
fcuts = [300 800 1500 2500 4000]; % band edges in Hz
bw = diff(fcuts);      % bandwidths

% Preallocate
bandSignals = cell(numBands,1);
envelopes = cell(numBands,1);
carriers = cell(numBands,1);
modulatedBands = cell(numBands,1);

%% Bandpass Filtering and Envelope Extraction
for b = 1:numBands
    % Band edges
    f1 = fcuts(b);
    f2 = fcuts(b+1);

    % Design Butterworth bandpass filter
    [B, A] = butter(order, [f1 f2]/(Fs/2), 'bandpass');
    bandSig = filter(B, A, x);
    bandSignals{b} = bandSig;

    % Hilbert transform to extract envelope
    analyticSig = hilbert(bandSig);
    env = abs(analyticSig);
    
    % Low-pass filter the envelope to smooth it (cutoff ~ 50 Hz)
    [Blp, Alp] = butter(2, 50/(Fs/2), 'low');
    envSmooth = filter(Blp, Alp, env);
    envelopes{b} = envSmooth;

    % Generate noise carrier (band-limited noise in same band)
    noise = randn(size(x));
    noiseBand = filter(B, A, noise);
    carriers{b} = noiseBand;

    % Envelope modulation
    modulatedBands{b} = envSmooth .* noiseBand;
end

%% Reconstructed Speech
y = zeros(size(x));
for b = 1:numBands
    y = y + modulatedBands{b};
end
y = y / max(abs(y)); % normalization

%% Results and Plots
% Time-domain signals
figure;
subplot(3,1,1);
plot(t, x); title('Original Speech Signal'); xlabel('Time [s]'); ylabel('Amplitude');
xlim([0 0.05]);

subplot(3,1,2);
plot(t, bandSignals{1}); title('Example Bandpass Signal (Band 1)'); xlabel('Time [s]');
xlim([0 0.05]);

subplot(3,1,3);
plot(t, envelopes{1}); title('Extracted Envelope (Band 1)'); xlabel('Time [s]');
xlim([0 0.05]);

% Frequency responses
figure;
for b = 1:numBands
    [H, F] = freqz(bandSignals{b},1,Nfft,Fs);
    plot(F, abs(H)); hold on;
end
title('Frequency Responses of Bandpass Channels');
xlabel('Frequency [Hz]'); ylabel('Magnitude');
legend('Band 1','Band 2','Band 3','Band 4');

% Reconstructed vs Original
figure;
subplot(2,1,1);
plot(t, x); title('Original Speech');
xlabel('Time [s]'); ylabel('Amplitude'); xlim([0 0.05]);

subplot(2,1,2);
plot(t, y); title('Reconstructed Speech');
xlabel('Time [s]'); ylabel('Amplitude'); xlim([0 0.05]);

% Listen
disp('Playing original speech...');
sound(x, Fs);
pause(length(x)/Fs + 1);
disp('Playing reconstructed speech...');
sound(y, Fs);

%% Objective Results
% Intelligibility measure (Envelope correlation)
corrVals = zeros(numBands,1);
for b = 1:numBands
    corrVals(b) = corr(envelopes{b}, abs(hilbert(bandSignals{b})));
end
fprintf('Average envelope correlation (intelligibility metric): %.2f\n', mean(corrVals));
