# Vibration Anomaly Detection using PSD

A Julia-based project that detects mechanical faults in rotating machinery by analyzing synthetic sensor data in the frequency domain using **Power Spectral Density (Densité Spectrale de Puissance)**.

## What this project does
In predictive maintenance, raw vibration data (Time Domain) often hides early-stage mechanical faults. This project shifts the analysis to the Frequency Domain to easily spot anomalies.

1. **Synthetic Sensor Generation**: Simulates accelerometer data for a healthy motor (50Hz fundamental + harmonics) and a faulty motor (injects a 345Hz bearing defect frequency + friction noise).
2. **Power Spectral Density (PSD)**: Uses Welch's method (via the `DSP.jl` package) to convert raw time-series data into a clean frequency profile.
3. **Statistical Anomaly Detection**: Trains a baseline of "healthy" vibrations, calculates the Mean and Standard Deviation, and triggers an alarm if a new signal exceeds the `Mean + 4*StdDev` threshold at any frequency.

## Prerequisites
- [Julia](https://julialang.org/downloads/) (v1.6 or higher recommended)

## How to Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/YOUR_USERNAME/vibration-anomaly-psd.git
   cd vibration-anomaly-psd
   ```
2. Install dependencies:
   ```bash
   julia --project -e 'using Pkg; Pkg.instantiate()'
   ```
3. Run the main script:
   ```bash
   julia --project src/main.jl
   ```

## Project Structure

- `src/`:
  - `main.jl`: Master execution script and visualization
  - `data_generator.jl`: Synthetic sensor data simulator
  - `psd_engine.jl`: Welch's method PSD computation
  - `detector.jl`: Statistical baseline training & anomaly logic
- `data/`:
  - `results/`: Output directory for anomaly detection results

## Results
When you run `main.jl`, the script will output two distinct plots in the `data/` folder:
- `results.png`: A combined plot showing both the time-domain and PSD domain visualizations.

## License 
This project is licensed under the MIT License
