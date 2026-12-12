import std;
import time_instant from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let v: i64[5] = [-1, 0, 1, 999999999, 1000000000]; for i in 55 { let s = i / 5 - 5; let n = v[i % 5]; let x, ok = time_instant::to_unix(s, n); let t = time_instant::from_unix(x); law(i, i % 5 >= 1 && i % 5 <= 3, ok, if ok { t.sec == s && t.nano == n } else { x == 0 }); }
}
