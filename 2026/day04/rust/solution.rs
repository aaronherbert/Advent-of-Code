use std::io::Read;

fn min_period(s: &[u8]) -> usize {
    let n = s.len();
    if n == 0 {
        return 0;
    }
    let mut stamp = vec![0usize; n + 1];
    let mut val = vec![0u8; n + 1];
    for p in 1..=n {
        let mut ok = true;
        for (i, &c) in s.iter().enumerate() {
            if c == b'?' {
                continue;
            }
            let r = i % p;
            if stamp[r] != p {
                stamp[r] = p;
                val[r] = c;
            } else if val[r] != c {
                ok = false;
                break;
            }
        }
        if ok {
            return p;
        }
    }
    n
}

fn main() {
    let mut inp = String::new();
    std::io::stdin().read_to_string(&mut inp).unwrap();
    let mut total = 0;
    let mut all: Vec<u8> = Vec::new();
    for line in inp.lines() {
        let l = line.trim().as_bytes();
        if l.is_empty() {
            continue;
        }
        total += min_period(l);
        all.extend_from_slice(l);
    }
    println!("{}", total);
    println!("{}", min_period(&all));
}
