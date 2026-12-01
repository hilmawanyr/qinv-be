pub enum RandomType {
    Alphabet,
    Alphanumeric,
    Numeric,
}

pub trait StrGen: Send + Sync {
    fn rand(&self, kind: RandomType, len: usize) -> String;
}
