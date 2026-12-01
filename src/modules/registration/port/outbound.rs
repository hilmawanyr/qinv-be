use async_trait::async_trait;

use crate::modules::registration::{
    domain::{entity::Registration, error::RegisError},
    port::inbound::VerifySignUpArgs,
};

#[async_trait]
pub trait RegisRepo: Send + Sync {
    async fn save(&self, data: &Registration) -> Result<Registration, RegisError>;
    async fn find(&self, data: &VerifySignUpArgs) -> Result<Registration, RegisError>;
    async fn verify(&self, data: &Registration) -> Result<(), RegisError>;
}
