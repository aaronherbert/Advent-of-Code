use std::io::Read;

fn main() {
    let mut s = String::new();
    std::io::stdin().read_to_string(&mut s).unwrap();
    let lines: Vec<&str> = s.lines().map(|l| l.trim()).filter(|l| !l.is_empty()).collect();
    let h = lines.len() as i32;
    let w = lines.iter().map(|l| l.len()).max().unwrap_or(0) as i32;
    let mut g = vec![false; (h * w) as usize];
    let mut pts = vec![];
    for (r, l) in lines.iter().enumerate() {
        for (c, ch) in l.bytes().enumerate() {
            if ch == b'#' {
                g[r * w as usize + c] = true;
                pts.push((r as i32, c as i32));
            }
        }
    }
    let get = |r: i32, c: i32| -> bool {
        r >= 0 && r < h && c >= 0 && c < w && g[(r * w + c) as usize]
    };
    let n = h.max(w);
    let mut p1 = 0u64;
    let mut p2 = 0u64;
    for &(r, c) in &pts {
        for a in 1..n {
            for b in 0..n {
                if get(r + a, c + b) && get(r + a - b, c + b + a) && get(r - b, c + a) {
                    p2 += 1;
                    if b == 0 {
                        p1 += 1;
                    }
                }
            }
        }
    }
    println!("{}", p1);
    println!("{}", p2);
}
