import std;
import dsp_oscillator from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let freqs: i64[3] = [0, 1000, 5000];
    for wf in 0..4 {
        for fi in 0..3 {
            let fr = freqs[fi];
            var o = dsp_oscillator::OscSpec { waveform: wf, freq_hz: fr, sample_rate: 10000, phase_milli: 250, amplitude: 1000 };
            let res = dsp_oscillator::generate(o);
            let exp = (wf <= 2) && (fr > 0 && fr * 2 < 10000);
            let post = if exp {
                res.rc == 0 && abs(res.sample) <= 1000 && res.next_phase_milli < 1000
            } else {
                res.rc > 0 && res.sample == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
