import std;
import time_instant from "..";

fn main() {
    let t = time_instant::from_unix(-1); assert(t.sec == -1 && t.nano == 999999999); let n, ok = time_instant::to_unix(t.sec, t.nano); assert(ok && n == -1); let z, bad = time_instant::to_unix(9223372036, 854775808); assert(!bad);
    print("E2E OK");
}
