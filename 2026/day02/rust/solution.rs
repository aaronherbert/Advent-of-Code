use std::io::Read;

fn main() {
    let mut s = String::new();
    std::io::stdin().read_to_string(&mut s).unwrap();
    let idx = |c: char| "roygbv".find(c);
    let prog: Vec<usize> = s.chars().filter_map(idx).collect();
    let dist = |p: usize, c: usize| -> u64 {
        let d = (c + 6 - p) % 6;
        if d == 0 { 6 } else { d as u64 }
    };
    let mut p = 0usize;
    let mut t1 = 0u64;
    let mut cnt = [0usize; 6];
    for &c in &prog {
        t1 += dist(p, c);
        p = c;
        cnt[c] += 1;
    }
    let mut t2 = 0u64;
    p = 0;
    for _ in 0..prog.len() {
        for d in (1..=6).rev() {
            let c = (p + d) % 6;
            if cnt[c] > 0 {
                cnt[c] -= 1;
                t2 += d as u64;
                p = c;
                break;
            }
        }
    }
    println!("{}\n{}", t1, t2);
}
