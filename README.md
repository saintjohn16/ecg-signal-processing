
ECG Signal Processing Using MATLAB

 1. Project Overview

This biomedical engineering project demonstrates electrocardiogram (ECG) signal modelling, digital filtering, R-peak detection, and heart rate estimation using MATLAB.

A synthetic ECG signal was constructed mathematically, contaminated with artificial noise, and processed using digital filtering techniques. Filter performance was evaluated and optimised using quantitative error metrics.

 2. Project Objectives

- Construct a synthetic ECG waveform using Gaussian functions.
- Generate a continuous 10-second ECG recording.
- Simulate random noise and powerline interference.
- Design and implement a Butterworth digital filter.
- Detect R-peaks and estimate heart rate.
- Evaluate and optimise filtering performance using RMSE.

 3. Tools and Technologies

- MATLAB
- MATLAB Signal Processing Toolbox
- Digital Signal Processing
- Mathematical Modelling
- Numerical Analysis
- Data Visualisation
- GitHub

 4. Methodology

 4.1 ECG Waveform Modelling

The P, Q, R, S, and T components were modelled using Gaussian functions and combined through signal superposition.

![Synthetic ECG Waveform](ecg_waveform.png)

4.2 Continuous Signal Generation

| Parameter | Value |
|---|---:|
| Sampling frequency | 500 Hz |
| Sampling interval | 0.002 s |
| Recording duration | 10 s |
| Total samples | 5,000 |
| Simulated heart rate | 60 BPM |

![Continuous ECG Signal](continuous_ecg.png)

4.3 Noise Simulation and Digital Filtering

Gaussian random noise and 60 Hz powerline interference were introduced into the synthetic ECG signal.

An initial Butterworth bandpass filter with a passband of 0.5–40 Hz was evaluated. However, this increased the waveform reconstruction error.

The filter was subsequently replaced with a fourth-order Butterworth low-pass filter with a cutoff frequency of 40 Hz. Zero-phase filtering was implemented using MATLAB's `filtfilt` function.

![ECG Filtering Comparison](ecg_filtering.png)

4.4 R-Peak Detection

R-peaks were identified using MATLAB's `findpeaks` function. Heart rate was estimated from the mean interval between successive R-peaks.

![R-Peak Detection](r_peak_detection.png)

5. Results

| Performance Metric | Result |
|---|---:|
| Expected heart rate | 60.00 BPM |
| Estimated heart rate | 60.01 BPM |
| Detected heartbeats | 10 out of 10 |
| Relative heart rate error | Approximately 0.017% |
| RMSE before filtering | 0.0872 mV |
| RMSE after initial bandpass filtering | 0.1036 mV |
| RMSE after optimised low-pass filtering | 0.0194 mV |
| RMSE reduction relative to unfiltered signal | 77.75% |

The optimised filter substantially reduced waveform reconstruction error while preserving the R-peaks required for heart rate estimation.

6. Engineering Skills Demonstrated

- MATLAB programming and vector operations
- Mathematical modelling of biomedical signals
- Digital filter design and implementation
- Signal noise simulation
- Peak detection and feature extraction
- Quantitative performance evaluation
- Engineering troubleshooting and optimisation
- Technical documentation

7. How to Run

1. Download or clone this repository.
2. Open `ecg_signal_processing.m` in MATLAB.
3. Ensure the Signal Processing Toolbox is available.
4. Run the script.
5. Review the generated figures and numerical results.

8. Limitations and Future Improvements

This project uses synthetic ECG data with a constant heart rate under controlled noise conditions.

Future improvements include:

- Analysis of real ECG recordings.
- Simulation of variable heart rates.
- Adaptive R-peak detection.
- Evaluation under different noise conditions.
- Comparison of alternative digital filtering techniques.

9. Disclaimer

This project was developed for educational and engineering portfolio purposes. It has not been clinically validated and is not intended for medical diagnosis.

10. Author

Second-Year Biomedical Engineering Student

GitHub: [saintjohn16](https://github.com/saintjohn16)
