use async_trait::async_trait;
use uuid::Uuid;

use crate::modules::otp::domain::{entity::Otp, error::OtpError};

pub struct FindOtpArg {
    pub otp: String,
    pub trx_id: String,
    pub owner_id: Uuid,
}

#[async_trait]
pub trait OtpRepo: Send + Sync {
    async fn save(&self, otp: &Otp) -> Result<(), OtpError>;
    async fn find(&self, args: &FindOtpArg) -> Result<Otp, OtpError>;
    async fn update_to_use(&self, args: &FindOtpArg) -> Result<(), OtpError>;
}
