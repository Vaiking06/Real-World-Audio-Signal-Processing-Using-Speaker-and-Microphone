# Real-World Audio Signal Processing Using Speaker and Microphone

An experimental Digital Signal Processing project exploring audio signal generation, playback, recording, and analysis using MATLAB, a speaker, and a microphone.

The project investigates how audio signals behave when transmitted through a real-world acoustic environment and recorded at different speaker–microphone separation distances.

---

## Project Overview

The objective of this project is to study the characteristics of audio signals before and after acoustic transmission, and to understand how the speaker, microphone, and propagation distance influence the received signals.

Five different audio signals are generated in MATLAB, saved as `.wav` files, played through laptop stereo speakers, and recorded using a smartphone microphone at three different distances:

- 3 metres
- 5 metres
- 7 metres

The original and recorded signals are subsequently analysed and compared in the time domain, frequency domain, and time-frequency domain.

## Project Objectives

- Understand the operating principles of speakers and microphones.
- Generate different audio signals using MATLAB.
- Investigate the harmonic composition and timbre of musical sounds.
- Transmit generated signals through a speaker.
- Acquire the transmitted audio using a microphone.
- Investigate the effect of speaker–microphone separation on the received signals.
- Compare original and recorded waveforms.
- Perform frequency-domain analysis using the Fast Fourier Transform (FFT).
- Examine time-varying frequency characteristics using time-frequency analysis.

---

## 1. Speaker and Microphone Fundamentals

### Working Principle of a Speaker

A dynamic loudspeaker converts an electrical audio signal into sound waves using electromagnetic induction.

Its major components include:
- Permanent magnet
- Voice coil
- Diaphragm (cone)
- Suspension

The voice coil is attached to the diaphragm and placed within the magnetic field of the permanent magnet.

**Positive Half Cycle**

When current flows through the voice coil in one direction, the resulting magnetic field causes repulsion between the coil and the permanent magnet arrangement. The coil moves outward, pushing the diaphragm and producing compressions in the surrounding air.

**Negative Half Cycle**

When the input current reverses direction, the magnetic interaction reverses. The coil moves inward, pulling the diaphragm and producing rarefactions in the surrounding air.

The continuous movement of the diaphragm produces longitudinal sound waves corresponding to the applied electrical signal.

### Working Principle of a Dynamic Microphone

A dynamic microphone operates on electromagnetic induction.

Its major components include:
- Diaphragm
- Voice coil
- Permanent magnet
- Magnetic structure

When sound waves reach the diaphragm, they cause it to vibrate. Since the voice coil is attached to the diaphragm, it also moves within the magnetic field.

This movement induces an electrical voltage across the coil, producing an output corresponding to the received sound.

Thus, a dynamic microphone converts acoustic energy into electrical energy.

### Frequency Response

The frequency response of a speaker or microphone describes how effectively it reproduces or captures different frequencies.

Ideally, a flat frequency response indicates uniform reproduction across the frequency range. In practice, speakers and microphones exhibit variations in sensitivity at different frequencies.

This becomes particularly important when analysing recorded signals, since the received spectrum may differ from the original spectrum due to the frequency characteristics of the playback and recording devices.

---

## 2. Signal Generation

Five different signals are generated using MATLAB.

The signals include:

1. **Signal 1:** 500 Hz cosine signal.
2. **Signal 2:** Frequency-varying siren signal, consisting of an up-chirp and a down-chirp.
3. **Signal 3:** Synthesized musical signal.
4. **Signal 4:** Synthesized musical signal.
5. **Signal 5:** Synthesized musical signal.

### Musical Tone Synthesis and Timbre

Timbre is the quality of a musical sound that distinguishes one instrument from another, even when both instruments produce the same fundamental frequency.

Different instruments have different harmonic compositions. These harmonics contribute to the characteristic sound or personality of an instrument.

In this project, trumpet and bell sounds were investigated.

For a given fundamental frequency, the contributing harmonics and their relative amplitudes were examined. The musical sounds were then approximated by appropriately combining sinusoidal components at the corresponding harmonic frequencies.

This demonstrates how complex musical sounds can be synthesized using combinations of simpler sinusoidal signals.

### Generated Signal Waveforms

The following figures illustrate the generated signals in the time domain.

![Signal 1 Waveform](Plots/waveform_1.png)

![Signal 2 Waveform](Plots/waveform_2.png)

![Signal 3 Waveform](Plots/waveform_3.png)

![Signal 4 Waveform](Plots/waveform_4.png)

![Signal 5 Waveform](Plots/waveform_5.png)

### Listen to the Original Signals

The following links open the original WAV files directly. Browser playback depends on the browser's handling of WAV files.

| Signal | Audio |
|---|---|
| Signal 1 – 500 Hz Cosine | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal1.wav) |
| Signal 2 – Siren | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal2.wav) |
| Signal 3 | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal3.wav) |
| Signal 4 | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal4.wav) |
| Signal 5 | [▶ Listen](https://raw.githubusercontent.com/Vaiking06/Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/main/Audio/Signal5.wav) |

---

## 3. Experimental Setup and Recording

The experiment uses laptop stereo speakers to reproduce MATLAB-generated audio signals and a smartphone's built-in microphone to capture the resulting acoustic signals.

The laptop produces mono audio through both stereo speakers (dual-mono playback).

The smartphone microphone is positioned at three different distances from the speaker:

- 3 m
- 5 m
- 7 m

The recorded audio is saved for subsequent signal analysis.

### Experimental Parameters

| Parameter | Value |
|---|---|
| Signal Generation | MATLAB |
| Playback Device | Laptop Stereo Speakers |
| Playback Configuration | Dual Mono |
| Recording Device | Smartphone Microphone |
| Number of Generated Signals | 5 |
| Recording Distances | 3 m, 5 m, 7 m |
| Sampling Frequency | 48,000 Hz |
| Signal Format | WAV |

---

## 4. Signal Analysis

The generated and recorded signals are analysed using three complementary approaches.

### Time-Domain Analysis

Time-domain plots are used to examine amplitude variations of the original and recorded signals.

The waveforms are compared across different recording distances to observe changes in signal amplitude and shape.

### Frequency-Domain Analysis

The Fast Fourier Transform (FFT) is used to examine the frequency components of the signals.

The frequency spectra of the original and recorded signals are compared to investigate changes in their spectral characteristics after acoustic transmission.

### Time-Frequency Analysis

Time-frequency analysis is performed using windowed FFT processing to observe how the frequency content evolves over time.

A 256-point FFT is used for the time-frequency visualizations, with 90% overlap between successive analysis frames.

---

## 5. Recorded Signal Analysis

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

## 6. Experimental Observations and Findings

The recorded signals were compared at 3 m, 5 m, and 7 m to understand the effects of acoustic propagation and the characteristics of the recording equipment.

### 1. Effect of Distance on Signal-to-Noise Ratio

One of the major observations was the reduction in the received signal amplitude as the microphone was moved farther away from the speaker.

The background noise level remained approximately similar across the different recording distances, whereas the received signal amplitude decreased.

Consequently, the signal power decreased while the noise power remained approximately unchanged, resulting in a reduction in the Signal-to-Noise Ratio (SNR).

Therefore, increasing the separation between the speaker and microphone resulted in a lower SNR.

### 2. Frequency Response Limitations

It was observed that frequencies beyond approximately 5 kHz could not be recorded accurately for most of the signals, irrespective of the recording distance.

This may be attributed to the frequency-response limitations of the smartphone's built-in microphone, which is primarily designed for speech recording.

The recording device therefore introduced limitations in the captured frequency content, affecting the accuracy of the recorded spectra.

### 3. Reproduction of Sinusoidal Signals

The 500 Hz cosine signal was reproduced relatively accurately at all three recording distances.

Even at 7 m, the recorded waveform retained a shape closely resembling the original sinusoid.

Although the amplitude decreased and minor variations due to noise were observed, the overall waveform characteristics were largely preserved.

This demonstrates the ability of the speaker and microphone system to reproduce relatively simple sinusoidal signals accurately.

### 4. Reproduction of Sawtooth Signals

The sawtooth waveform contains sharp discontinuities when transitioning from its positive peak to its negative peak.

Such abrupt transitions are difficult for physical speaker and microphone systems to reproduce accurately because the mechanical movement of the voice coil and diaphragm cannot respond instantaneously.

Consequently, the recorded sawtooth waveform exhibited noticeable deviations from the original signal.

This illustrates how the physical limitations of electroacoustic transducers affect the reproduction of signals containing rapid amplitude transitions and higher-frequency components.

---

## 7. Recorded Audio Samples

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

Recordings of Signals 3, 4, and 5 at all three distances are also available in the `Audio/` directory.

---

## 8. MATLAB Implementation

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

## 9. Project Documentation

The project is documented through a detailed written report and an accompanying presentation.

### Final Project Report

For a detailed explanation of the theoretical background, experimental setup, implementation, and signal analysis, refer to the final project report.

**[View Final Project Report (PDF)](DSP_Project_Final_Report.pdf)**

### Project Presentation

The accompanying presentation, *Playing and Recording Signals*, covers:

- Working principles of speakers and dynamic microphones.
- Frequency response and timbre.
- MATLAB-based signal generation and harmonic synthesis.
- Practical playback and recording methodology.
- Recorded signal analysis and experimental observations.

**[View Project Presentation (PPTX)](Playing_and_Recording_Signals.pptx)**

---

## 10. Repository Structure

```text
Real-World-Audio-Signal-Processing-Using-Speaker-and-Microphone/
│
├── Audio/
│   ├── Original WAV signals
│   └── Recorded WAV signals at 3 m, 5 m and 7 m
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
├── Playing_and_Recording_Signals.pptx
├── LICENSE
└── README.md
```

---

## 11. Tools and Technologies

- MATLAB
- Digital Signal Processing
- Fast Fourier Transform (FFT)
- Time-Domain Signal Analysis
- Frequency-Domain Analysis
- Time-Frequency Analysis
- Harmonic Synthesis
- Audio Signal Generation and Recording
- Acoustic Signal Analysis

---

## Contributors

- **Vaikunth R**
- **Surya Sumeet Singh**
- **Shudharshan A**

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
