use async_trait::async_trait;

use crate::modules::registration::domain::error::RegisError;

pub struct SignUpArgs {
    pub name: String,
    pub email: String,
    pub password: String,
}

pub struct VerifySignUpArgs {
    pub otp: String,
    pub trx_id: String,
}

#[async_trait]
pub trait RegisService: Send + Sync {
    async fn sign_up(&self, data: &SignUpArgs) -> Result<String, RegisError>;
    async fn verify(&self, data: &VerifySignUpArgs) -> Result<(), RegisError>;
}
