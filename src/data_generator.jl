using Random
using Distributions

function generate_vibration_signal(duration::Float64, fs::Float64, f_rpm::Float64; is_anomalous::Bool=false)
    t = 0:(1/fs):(duration - 1/fs)
    N = length(t)

    # Normal vibration profile
    signal = 1.5 * sin.(2π * f_rpm * t) +
             0.6 * sin.(2π * 2 * f_rpm * t) +
             0.2 * sin.(2π * 3 * f_rpm * t) +
             0.3 * randn(N)

    if is_anomalous
        # Simulate mechanical fault (example: defect at 345 Hz)
        f_fault = 345.0
        signal += 2.5 * sin.(2π * f_fault * t)
        signal += 1.2 * randn(N) # Increased noise
    end

    return signal, t
end
