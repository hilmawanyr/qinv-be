#[derive(Debug, thiserror::Error)]
pub enum GlobalError {
    #[error("Data not found")]
    NotFound,
}
