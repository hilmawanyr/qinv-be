use rand::RngExt;

use crate::modules::shared::rand_str::{RandomType, StrGen};

pub struct StrGenImpl {}

impl StrGen for StrGenImpl {
    fn rand(&self, kind: RandomType, len: usize) -> String {
        let charset: &[u8] = match kind {
            RandomType::Alphabet => b"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
            RandomType::Alphanumeric => {
                b"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            }
            RandomType::Numeric => b"0123456789",
        };

        let mut rng = rand::rng();

        (0..len)
            .map(|_| {
                let idx = rng.random_range(0..charset.len());
                charset[idx] as char
            })
            .collect()
    }
}
