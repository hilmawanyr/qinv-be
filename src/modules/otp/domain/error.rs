#[derive(Debug, thiserror::Error)]
pub enum OtpError {
    #[error("Invalid OTP")]
    Invalid,

    #[error("OTP not found")]
    NotFound,

    #[error("OTP expired")]
    Expired,

    #[error("OTP has used")]
    HasUsed,

    #[error("Failed when find OTP, {0}")]
    Internal(String),
}
