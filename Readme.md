

# 🎙️ Speech Signal Reconstruction using Multi-Band Envelope Modulation

## 📌 Project Overview

This project demonstrates **speech signal reconstruction** using **multi-band envelope modulation** in MATLAB.
The system applies bandpass filtering, Hilbert transform, and envelope extraction to reconstruct intelligible speech signals from filtered noise carriers.

---

## 🎯 Objectives

* Architect a speech processing system for reconstruction.
* Use **4th-order Butterworth bandpass filters** across 4 bands to isolate speech components.
* Extract frequency responses and envelopes via **Hilbert transform**.
* Reconstruct intelligible speech using filtered noise carriers and smoothed envelopes.

---

## ⚙️ Methodology

1. **Preprocessing**

   * Load input speech signal.
   * Normalize and prepare for analysis.

2. **Bandpass Filtering**

   * Apply **4th-order Butterworth bandpass filters** across 4 frequency bands.
   * Isolate critical speech components.

3. **Envelope Extraction**

   * Use **Hilbert transform** to compute analytic signal.
   * Extract amplitude envelopes.
   * Apply low-pass filtering to smooth envelopes.

4. **Signal Reconstruction**

   * Generate noise carriers in each band.
   * Modulate with extracted envelopes.
   * Sum modulated carriers to reconstruct final speech.

5. **Evaluation**

   * Compare original and reconstructed signals.
   * Compute intelligibility using envelope correlation (>90%).



## 📊 Results

* Achieved **>90% intelligibility** in reconstructed speech.
* Clear preservation of speech characteristics across bands.

### Sample Plots

* Original vs. reconstructed waveform
* Filter responses (4-band Butterworth)
* Extracted envelopes
* Intelligibility metrics

---

## 🚀 How to Run

1. Clone this repository:

   ```bash
   git clone https://github.com/your-username/speech-signal-reconstruction.git
   cd speech-signal-reconstruction
   ```

2. Open MATLAB and set the current folder to the project directory.

3. Run the main script:

   ```matlab
   main.m
   ```

4. The script will:

   * Load `speech.wav` (you can replace with your own speech file).
   * Perform multi-band processing.
   * Generate plots and reconstructed audio.

---

## 📂 Repository Structure

```
📁 speech-signal-reconstruction
 ├── main.m              % MATLAB main script
 ├── speech.wav          % Sample input speech file
 ├── results/            % Generated plots and audio outputs
 └── README.md           % Project documentation
```

---

## 🔮 Future Work

* Extend to **8–12 bands** for higher intelligibility.
* Apply **machine learning** for adaptive band selection.
* Real-time implementation for speech enhancement applications.

---


