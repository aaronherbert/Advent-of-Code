use std::collections::HashSet;
use std::io::Read;

enum B {
    App(String),
    Mul(u64),
    Div(u64),
    Rep(String, String),
    Oct,
    Bksp,
}

fn apply(v: u64, b: &B) -> Option<u64> {
    match b {
        B::App(a) => {
            if v == 0 {
                a.parse().ok()
            } else {
                format!("{}{}", v, a).parse().ok()
            }
        }
        B::Mul(a) => v.checked_mul(*a),
        B::Div(a) => {
            if *a == 0 {
                None
            } else {
                Some(v / a)
            }
        }
        B::Rep(a, c) => v.to_string().replace(a.as_str(), c).parse().ok(),
        B::Oct => format!("{:o}", v).parse().ok(),
        B::Bksp => Some(v / 10),
    }
}

fn main() {
    let mut s = String::new();
    std::io::stdin().read_to_string(&mut s).unwrap();
    let mut bs = Vec::new();
    let mut rest = s.as_str();
    while let Some(i) = rest.find('[') {
        let j = match rest[i..].find(']') {
            Some(j) => i + j,
            None => break,
        };
        let t = rest[i + 1..j].trim();
        rest = &rest[j + 1..];
        let b = if t == "oct" {
            B::Oct
        } else if t == "bksp" {
            B::Bksp
        } else if let Some(x) = t.strip_prefix('*') {
            B::Mul(x.parse().unwrap())
        } else if let Some(x) = t.strip_prefix('/') {
            B::Div(x.parse().unwrap())
        } else if let Some((a, c)) = t.split_once("->") {
            B::Rep(a.to_string(), c.to_string())
        } else {
            B::App(t.to_string())
        };
        bs.push(b);
    }
    // part 1
    let mut seen: HashSet<u64> = HashSet::new();
    seen.insert(0);
    let mut front = vec![0u64];
    for _ in 0..3 {
        let mut nf = Vec::new();
        for &v in &front {
            for b in &bs {
                if let Some(n) = apply(v, b) {
                    if seen.insert(n) {
                        nf.push(n);
                    }
                }
            }
        }
        front = nf;
    }
    let p1: u64 = seen.iter().sum();
    // part 2
    let mut vis = vec![false; 10000];
    vis[0] = true;
    let mut st = vec![0u64];
    while let Some(v) = st.pop() {
        for b in &bs {
            if let Some(n) = apply(v, b) {
                if n <= 9999 && !vis[n as usize] {
                    vis[n as usize] = true;
                    st.push(n);
                }
            }
        }
    }
    let p2: u64 = (0..10000u64).filter(|&i| vis[i as usize]).sum();
    println!("{}\n{}", p1, p2);
}
