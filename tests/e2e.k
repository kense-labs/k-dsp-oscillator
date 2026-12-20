import std;
import dsp_oscillator from "..";

fn main() {
    var o = dsp_oscillator::OscSpec { waveform: 0, freq_hz: 1000, sample_rate: 10000, phase_milli: 0, amplitude: 1000 };
    let r = dsp_oscillator::generate(o);
    assert(r.ok && r.sample == 1000 && r.next_phase_milli == 100);

    var nyq = dsp_oscillator::OscSpec { waveform: 0, freq_hz: 5000, sample_rate: 10000, phase_milli: 0, amplitude: 1000 };
    let e = dsp_oscillator::generate(nyq);
    assert(!e.ok && e.rc == 2);
    assert(dsp_oscillator::oscillator_diagnostic(e.rc) == "invalid_sample_rate_or_nyquist");
    assert(dsp_oscillator::oscillator_diagnostic(0) == "ok");
    assert(dsp_oscillator::oscillator_diagnostic(1) == "unsupported_waveform");
    assert(dsp_oscillator::oscillator_diagnostic(2) == "invalid_sample_rate_or_nyquist");
    assert(dsp_oscillator::oscillator_diagnostic(3) == "invalid_phase_or_amplitude");
    assert(dsp_oscillator::oscillator_diagnostic(99) == "unknown_error");
    var cov_s_1 = dsp_oscillator::OscSpec { waveform: -1, freq_hz: 1000, sample_rate: 10000, phase_milli: 0, amplitude: 1000 };
    let cov_r_1 = dsp_oscillator::generate(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = dsp_oscillator::OscSpec { waveform: 0, freq_hz: 1000, sample_rate: 7999, phase_milli: 0, amplitude: 1000 };
    let cov_r_2 = dsp_oscillator::generate(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    var cov_s_3 = dsp_oscillator::OscSpec { waveform: 0, freq_hz: 1000, sample_rate: 10000, phase_milli: -1, amplitude: 1000 };
    let cov_r_3 = dsp_oscillator::generate(cov_s_3);
    assert(!cov_r_3.ok && cov_r_3.rc == 3);
    var cov_w1 = dsp_oscillator::OscSpec { waveform: 1, freq_hz: 1000, sample_rate: 10000, phase_milli: 250, amplitude: 1000 };
    let cov_r1 = dsp_oscillator::generate(cov_w1);
    assert(cov_r1.ok && cov_r1.sample == -500);
    var cov_w2 = dsp_oscillator::OscSpec { waveform: 2, freq_hz: 1000, sample_rate: 10000, phase_milli: 250, amplitude: 1000 };
    let cov_r2 = dsp_oscillator::generate(cov_w2);
    assert(cov_r2.ok && cov_r2.sample == 0);
    print("E2E OK");
}
