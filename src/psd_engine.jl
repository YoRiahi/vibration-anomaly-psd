using DSP

function compute_psd(signal::Vector{Float64}, fs::Float64)
    pgram = welch_pgram(signal, fs=fs)

    freqs = freq(pgram)
    power_vals = power(pgram)

    return freqs, power_vals
end
