use chrono::{DateTime, Utc};
use uuid::Uuid;

pub struct Otp {
    pub code: String,
    pub trx_id: String,
    pub category: String,
    pub is_used: bool,
    pub note: Option<String>,
    pub expired_at: DateTime<Utc>,
    pub created_by: Uuid,
}

impl Otp {
    pub fn is_expired(&self) -> bool {
        Utc::now() > self.expired_at
    }
}
