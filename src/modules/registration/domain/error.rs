#[derive(Debug, thiserror::Error)]
pub enum RegisError {
    #[error("Email is invalid")]
    InvalidEmail,

    #[error("Email already taken")]
    EmailHasUsed,

    #[error(
        "Password must contain capital, lower, number, and symbol. And it must be at least 8 characters"
    )]
    InvalidPasswordChar,

    #[error("Registration data not found")]
    RegisNotFound,

    #[error("Registration failed, {0}")]
    Internal(String),
}
