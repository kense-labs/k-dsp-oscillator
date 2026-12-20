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
    print("E2E OK");
}
