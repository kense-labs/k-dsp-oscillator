namespace dsp_oscillator_core;

import std;

inline fn eval_wave(wave: i64, phase_milli: i64, amp: i64) -> i64 {
    if wave == 0 {
        return if phase_milli < 500 { amp } else { -amp };
    }
    if wave == 1 {
        return ((2 * phase_milli - 1000) * amp) / 1000;
    }
    let dist = abs(phase_milli - 500);
    return ((500 - 2 * dist) * amp) / 500;
}
