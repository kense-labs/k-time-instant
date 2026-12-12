namespace time_instant;

import std;

struct Instant { sec: i64, nano: i64 }
fn from_unix(n: i64) -> Instant {
    var sec = n / 1000000000; var rem = n % 1000000000;
    if rem < 0 { sec -= 1; rem += 1000000000; } return Instant { sec, rem };
}
fn to_unix(sec: i64, ns: i64) -> i64, bool {
    if ns < 0 || ns >= 1000000000 || sec < -9223372037 || sec > 9223372036 { return 0, false; }
    if sec == -9223372037 { if ns < 145224192 { return 0, false; } return (sec + 1) * 1000000000 - (1000000000 - ns), true; }
    if sec == 9223372036 && ns > 854775807 { return 0, false; }
    return sec * 1000000000 + ns, true;
}
