use std::io::{self, Read};

/// Part 2 adds this to the "Password start" value.
const PART_2_OFFSET: u128 = 100_000_000_000_000;

/// Letter at 1-indexed position `p` of the extended string.
///
/// The string is never built. Every letter after the seed is a copy of an
/// earlier letter, so we walk the position backwards until it lands in the seed.
fn char_at(seed: &[u8], mut p: u128) -> u8 {
    let len = seed.len() as u128;
    while p > len {
        // Position within the appended region (everything after the seed).
        let q = p - len;

        // Step n adds n letters, so its block covers q in
        //   n(n-1)/2 < q <= n(n+1)/2.
        // Estimate n with a square root, then correct any rounding error.
        let mut n = (((8 * q - 7) as f64).sqrt() as u128 + 1) / 2;
        while n * (n + 1) / 2 < q {
            n += 1;
        }
        while n * (n - 1) / 2 >= q {
            n -= 1;
        }

        // 0-indexed offset of the letter inside step n's block.
        let k = q - n * (n - 1) / 2 - 1;

        // Step n copies positions n..=2n-1 in reverse order.
        p = 2 * n - 1 - k;
    }
    seed[(p - 1) as usize]
}

/// The `length` letters starting at 1-indexed position `start`.
fn password(seed: &str, start: u128, length: u128) -> String {
    (0..length)
        .map(|i| char_at(seed.as_bytes(), start + i) as char)
        .collect()
}

/// Value of the input line that begins with `key`.
fn field<'a>(text: &'a str, key: &str) -> &'a str {
    text.lines()
        .find_map(|line| line.trim().strip_prefix(key))
        .unwrap_or_else(|| panic!("missing '{}' in input", key))
        .trim()
}

fn main() {
    let mut text = String::new();
    io::stdin()
        .read_to_string(&mut text)
        .expect("could not read input");

    let seed = field(&text, "Seed:");
    let start: u128 = field(&text, "Password start:")
        .parse()
        .expect("Password start must be a number");
    let length: u128 = field(&text, "Password length:")
        .parse()
        .expect("Password length must be a number");

    println!("Part 1: {}", password(seed, start, length));
    println!("Part 2: {}", password(seed, start + PART_2_OFFSET, length));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn part_1_example() {
        assert_eq!(password("abcde", 60, 8), "dceacbed");
    }

    #[test]
    fn part_2_example() {
        assert_eq!(password("abcde", 60 + PART_2_OFFSET, 8), "edebcaac");
    }

    #[test]
    fn matches_brute_force() {
        // Build the string the slow way and compare every position.
        let mut s: Vec<u8> = b"abcde".to_vec();
        let mut n = 1;
        while s.len() < 3000 {
            let block: Vec<u8> = s[n - 1..2 * n - 1].iter().rev().cloned().collect();
            s.extend(block);
            n += 1;
        }
        for (i, &c) in s.iter().enumerate() {
            assert_eq!(char_at(b"abcde", i as u128 + 1), c);
        }
    }
}