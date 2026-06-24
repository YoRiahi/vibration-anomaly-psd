using Plots

include("data_generator.jl")
include("detector.jl")

function main()
    fs, f_rpm, duration = 2000.0, 50.0, 2.0

    println("Training baseline...")
    mean_psd, std_psd = train_baseline(fs, f_rpm, 30)

    println("Generating test signals...")
    sig_normal, t = generate_vibration_signal(duration, fs, f_rpm; is_anomalous=false)
    sig_anomaly, _ = generate_vibration_signal(duration, fs, f_rpm; is_anomalous=true)

    println("Running detection...")
    is_anom_1, score_1, psd_1, thresh = detect_anomaly(sig_normal, fs, mean_psd, std_psd)
    is_anom_2, score_2, psd_2, _ = detect_anomaly(sig_anomaly, fs, mean_psd, std_psd)

    println("\n--- RESULTS ---")
    println("Normal Signal -> Anomaly: $is_anom_1 | Score: $(round(score_1, digits=4))")
    println("Faulty Signal -> Anomaly: $is_anom_2 | Score: $(round(score_2, digits=4))")

    # Visualization
    p1 = plot(t, sig_normal, label="Normal", title="Time Domain", ylabel="Amplitude", color=:blue, linewidth=0.8)
    plot!(t, sig_anomaly, label="Anomaly", color=:red, alpha=0.7, linewidth=0.8)

    freqs = compute_psd(sig_normal, fs)[1]
    p2 = plot(freqs, psd_1, label="Normal PSD", title="Power Spectral Density (DSP)", ylabel="Power", yscale=:log10, color=:blue)
    plot!(freqs, psd_2, label="Anomaly PSD", color=:red)
    plot!(freqs, thresh, label="Threshold", linestyle=:dash, color=:black)

    plot(p1, p2, layout=(2,1), size=(900,700))
    savefig("data/results.png")
    println("Plot saved to data/results.png")
end

main()
