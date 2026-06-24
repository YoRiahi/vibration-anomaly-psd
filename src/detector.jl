using Statistics
include("psd_engine.jl")
include("data_generator.jl")

"""
Trains a baseline profile from healthy machine data.
"""
function train_baseline(fs::Float64, f_rpm::Float64, n_samples::Int)
    baseline_powers = []
    for _ in 1:n_samples
        # Assuming generate_vibration_signal is loaded in main
        sig = generate_vibration_signal(2.0, fs, f_rpm; is_anomalous=false)[1]
        _, p = compute_psd(sig, fs)
        push!(baseline_powers, p)
    end
    matrix = hcat(baseline_powers...)
    return mean(matrix, dims=2)[:], std(matrix, dims=2)[:]
end

"""
Detects anomalies by comparing test PSD against the baseline threshold.
"""
function detect_anomaly(test_signal::Vector{Float64}, fs::Float64, mean_psd::Vector, std_psd::Vector; sensitivity=4.0)
    _, test_psd = compute_psd(test_signal, fs)
    threshold = mean_psd .+ (sensitivity * std_psd) .+ 1e-6

    is_anomaly = any(test_psd .> threshold)
    anomaly_score = sum(max.(test_psd .- threshold, 0.0))

    return is_anomaly, anomaly_score, test_psd, threshold
end
