namespace dsp_oscillator;

import std;
import .internal.dsp_oscillator_core;

struct OscSpec {
    waveform:    i64 = 0,
    freq_hz:     i64 = 440,
    sample_rate: i64 = 48000,
    phase_milli: i64 = 0,
    amplitude:   i64 = 1000,
}

struct OscSample {
    ok:               bool = false,
    rc:               i64  = 0,
    sample:           i64  = 0,
    next_phase_milli: i64  = 0,
}

inline fn oscillator_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_waveform"; }
    if rc == 2 { return "invalid_sample_rate_or_nyquist"; }
    if rc == 3 { return "invalid_phase_or_amplitude"; }
    return "unknown_error";
}

inline fn generate(req: OscSpec&) -> OscSample {
    if req.waveform < 0 || req.waveform > 2 {
        return OscSample { ok: false, rc: 1, .. };
    }
    if req.sample_rate < 8000 || req.sample_rate > 192000 {
        return OscSample { ok: false, rc: 2, .. };
    }
    if req.freq_hz <= 0 || req.freq_hz * 2 >= req.sample_rate {
        return OscSample { ok: false, rc: 2, .. };
    }
    if req.phase_milli < 0 || req.phase_milli >= 1000 || req.amplitude < 0 {
        return OscSample { ok: false, rc: 3, .. };
    }
    let s = dsp_oscillator_core::eval_wave(req.waveform, req.phase_milli, req.amplitude);
    let step = (req.freq_hz * 1000) / req.sample_rate;
    let np = (req.phase_milli + step) % 1000;
    return OscSample { ok: true, rc: 0, sample: s, next_phase_milli: np };
}
