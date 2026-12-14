# Real-World Audio Signal Processing Using Speaker and Microphone

An experimental Digital Signal Processing project exploring audio signal generation, playback, recording, and analysis using MATLAB, a physical speaker, and a microphone.

The project investigates how audio signals behave when transmitted through a real-world acoustic environment and recorded at different speaker–microphone separation distances.

---

## Project Overview

The objective of this project is to study the characteristics of audio signals before and after acoustic transmission, and to understand how the speaker, microphone, and propagation distance influence the received signals.

Five different audio signals are generated in MATLAB, saved as `.wav` files, played through a physical speaker, and recorded using a microphone at three different distances:

- 3 metres
- 5 metres
- 7 metres

The original and recorded signals are subsequently analysed and compared in the time domain, frequency domain, and time-frequency domain.

## Project Objectives

- Generate five distinct audio signals using MATLAB.
- Understand the operating principles and frequency characteristics of speakers and microphones.
- Transmit the generated signals through a physical speaker.
- Acquire the transmitted audio using a microphone.
- Investigate the effect of speaker–microphone separation on the received signals.
- Compare original and recorded waveforms.
- Perform frequency-domain analysis using the Fast Fourier Transform (FFT).
- Examine time-varying frequency characteristics using time-frequency analysis.

---

## Experimental Setup

The experiment uses a physical speaker to reproduce MATLAB-generated audio signals and a microphone to capture the resulting acoustic signals.

The recorded signals are acquired at three different separation distances to investigate the effect of distance on signal amplitude and spectral characteristics.

![Experimental Setup](Reference_Images/topic.png)

### Signal Generation and Recording Parameters

| Parameter | Value |
|---|---|
| Sampling Frequency | 48,000 Hz |
| Number of Generated Signals | 5 |
| Recording Distances | 3 m, 5 m, 7 m |
| Signal Format | WAV |
| Processing Environment | MATLAB |

---

## Signal Generation

Five different signals are generated using MATLAB:

1. **Signal 1:** 500 Hz cosine signal.
2. **Signal 2:** Frequency-varying siren signal.
3. **Signal 3:** Synthesized trumpet-tone melody.
4. **Signal 4:** Synthesized musical signal using Samsung-tone harmonic characteristics.
5. **Signal 5:** Synthesized Mahaan musical signal.

The generated audio samples are stored in the `Audio/` directory.

### Listen to the Original Signals

The following links open the original WAV files directly. Use your browser's audio player to listen without manually downloading the files.

| Signal | Audio |
|---|---|
| Signal 1 – 500 Hz Cosine | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal1.wav) |
| Signal 2 – Siren | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal2.wav) |
| Signal 3 – Trumpet Melody | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal3.wav) |
| Signal 4 – Samsung Melody | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal4.wav) |
| Signal 5 – Mahaan Melody | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal5.wav) |

### Generated Signal Waveforms

The following figures illustrate the generated signals in the time domain.

![Signal 1 Waveform](Plots/waveform_1.png)

![Signal 2 Waveform](Plots/waveform_2.png)

![Signal 3 Waveform](Plots/waveform_3.png)

![Signal 4 Waveform](Plots/waveform_4.png)

![Signal 5 Waveform](Plots/waveform_5.png)

---

## Signal Analysis

The generated and recorded signals are analysed using three complementary approaches.

### 1. Time-Domain Analysis

Time-domain plots are used to examine amplitude variations of the original and recorded signals.

The waveforms are compared across different recording distances to observe changes in signal amplitude and shape.

### 2. Frequency-Domain Analysis

The Fast Fourier Transform (FFT) is used to examine the frequency components of the signals.

The frequency spectra of the original and recorded signals are compared to investigate changes in their spectral characteristics after acoustic transmission.

### 3. Time-Frequency Analysis

Time-frequency analysis is performed using windowed FFT processing to observe how the frequency content evolves over time.

A 256-point FFT is used for the time-frequency visualizations, with 90% overlap between successive analysis frames.

---

## Recorded Signal Analysis

The recorded signals are analysed individually for each of the five generated signals.

For every signal, the analysis includes:

- Overall time-domain waveform comparison.
- Partial waveform comparison.
- Frequency-domain spectrum comparison.
- Time-frequency representation.

### Signal 1 – Time-Domain Comparison

![Signal 1 Time-Domain Comparison](Plots/sig1_1.png)

### Signal 1 – Frequency and Time-Frequency Analysis

![Signal 1 Frequency and Time-Frequency Analysis](Plots/sig1_2.png)

### Signal 2 – Time-Domain Comparison

![Signal 2 Time-Domain Comparison](Plots/sig2_1.png)

### Signal 2 – Frequency and Time-Frequency Analysis

![Signal 2 Frequency and Time-Frequency Analysis](Plots/sig2_2.png)

### Analysis of Remaining Signals

The same analysis is performed for the remaining three signals.

| Signal | Time-Domain Analysis | Frequency-Domain and Time-Frequency Analysis |
|---|---|---|
| Signal 3 | [View Plot](Plots/sig3_1.png) | [View Plot](Plots/sig3_2.png) |
| Signal 4 | [View Plot](Plots/sig4_1.png) | [View Plot](Plots/sig4_2.png) |
| Signal 5 | [View Plot](Plots/sig5_1.png) | [View Plot](Plots/sig5_2.png) |

---

## Recorded Audio Samples

The original signals and their corresponding recordings at different distances are available in the `Audio/` directory.

### Signal 1

| Recording Distance | Audio |
|---|---|
| 3 m | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal1_3m.wav) |
| 5 m | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal1_5m.wav) |
| 7 m | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal1_7m.wav) |

### Signal 2

| Recording Distance | Audio |
|---|---|
| 3 m | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal2_3m.wav) |
| 5 m | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal2_5m.wav) |
| 7 m | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal2_7m.wav) |

The recordings for Signals 3, 4, and 5 at all three distances are also available in the `Audio/` directory.

---

## MATLAB Implementation

The project contains three MATLAB scripts, organized in the `Codes/` directory.

| File | Description |
|---|---|
| `GenerateSignals.m` | Generates the five audio signals and defines the signal-generation functions. |
| `OriginalPlots.m` | Performs time-domain, frequency-domain, and time-frequency analysis of the original generated signals. |
| `RecordedPlots.m` | Loads the original and recorded audio samples and generates comparative plots for different recording distances. |

### Running the Project

1. Clone or download this repository.
2. Open MATLAB.
3. Set the project root directory as the MATLAB working directory.
4. Ensure the audio files are accessible using the filenames referenced in the MATLAB scripts.
5. Run the scripts in the following order:

```matlab
run('Codes/GenerateSignals.m')
run('Codes/OriginalPlots.m')
run('Codes/RecordedPlots.m')
```

**Note:** The `audiowrite()` statements in `GenerateSignals.m` are currently commented out. Uncomment these statements if you want to regenerate the original WAV files.

The plotting scripts expect the audio files to be accessible from the current MATLAB working directory. Adjust the audio paths if running the scripts directly from the repository root.

The scripts use MATLAB functions such as `sawtooth`, `hann`, and `bartlett`; the corresponding Signal Processing Toolbox functions may be required.

---

## Repository Structure

```text
Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/
│
├── Audio/
│   ├── Signal1.wav
│   ├── Signal2.wav
│   ├── Signal3.wav
│   ├── Signal4.wav
│   ├── Signal5.wav
│   ├── Signal1_3m.wav
│   ├── Signal1_5m.wav
│   ├── Signal1_7m.wav
│   └── ... (remaining recorded samples)
│
├── Codes/
│   ├── GenerateSignals.m
│   ├── OriginalPlots.m
│   └── RecordedPlots.m
│
├── Plots/
│   ├── Generated signal waveforms
│   ├── Original signal analysis
│   └── Recorded signal comparisons
│
├── Reference_Images/
│   └── Speaker and microphone reference images
│
├── DSP_Project_Final_Report.pdf
├── LICENSE
└── README.md
```

---

## Project Report

For a detailed explanation of the theoretical background, experimental setup, implementation, and analysis, refer to the complete project report.

**[View / Download the Final Project Report](DSP_Project_Final_Report.pdf)**

---

## Tools and Technologies

- MATLAB
- Digital Signal Processing
- Fast Fourier Transform (FFT)
- Time-Domain Signal Analysis
- Frequency-Domain Analysis
- Time-Frequency Analysis
- Audio Signal Generation and Recording

---

## Contributors

- **Vaikunth R**
- **Surya Sumeet Singh**
- **Shudharshan A**

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
