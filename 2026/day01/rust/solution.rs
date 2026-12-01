use std::collections::HashMap;
use std::io::Read;

fn main() {
    let mut s = String::new();
    std::io::stdin().read_to_string(&mut s).unwrap();
    let mut m: HashMap<u64, u64> = HashMap::new();
    for t in s.split_whitespace() {
        if let Ok(v) = t.parse::<u64>() {
            *m.entry(v).or_insert(0) += 1;
        }
    }
    let mut v: Vec<(u64, u64)> = m.into_iter().map(|(k, c)| (c, k)).collect();
    v.sort();
    let n = v.len();
    let least: u64 = v.iter().take(3).map(|x| x.1).product();
    let most: u64 = v.iter().skip(n.saturating_sub(3)).map(|x| x.1).product();
    println!("{}", most);
    println!("{}", least);
}
