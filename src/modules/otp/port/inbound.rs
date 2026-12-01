use async_trait::async_trait;

use crate::modules::otp::domain::{entity::Otp, error::OtpError};

#[async_trait]
pub trait OtpService {
    async fn create(&self, module: String, note: Option<String>) -> Result<Otp, OtpError>;
}
