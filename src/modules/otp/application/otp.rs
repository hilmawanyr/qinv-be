use std::sync::Arc;

use async_trait::async_trait;

use crate::modules::{
    otp::{
        domain::{entity::Otp, error::OtpError},
        port::{inbound::OtpService, outbound::OtpRepo},
    },
    shared::rand_str::{RandomType, StrGen},
};

pub struct OtpServiceImpl {
    pub repo: Arc<dyn OtpRepo>,
    pub str_util: Arc<dyn StrGen>,
}

impl OtpServiceImpl {
    fn new(repo: Arc<dyn OtpRepo>, str_util: Arc<dyn StrGen>) -> Self {
        Self { repo, str_util }
    }
}

#[async_trait]
impl OtpService for OtpServiceImpl {
    pub async fn create(&self, module: String, note: Option<String>) -> Result<Otp, OtpError> {
        let code = self.str_util.rand(RandomType::Numeric, 6);
    }
}
