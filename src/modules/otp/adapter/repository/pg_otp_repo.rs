use async_trait::async_trait;
use sqlx::PgPool;

use crate::modules::otp::{
    domain::{entity::Otp, error::OtpError},
    port::outbound::{FindOtpArg, OtpRepo},
};

pub struct OtpRepoImpl {
    pub db: PgPool,
}

impl OtpRepoImpl {
    pub fn new(db: PgPool) -> Self {
        Self { db }
    }
}

#[async_trait]
impl OtpRepo for OtpRepoImpl {
    async fn save(&self, otp: &Otp) -> Result<(), OtpError> {
        sqlx::query!(
            r#"
                INSERT INTO otp (otp, trx_id, category, expired_at, note, created_by)
                VALUES ($1, $2, $3, $4, $5, $6)
            "#,
            otp.code,
            otp.trx_id,
            otp.category,
            otp.expired_at,
            otp.note,
            otp.created_by
        )
        .execute(&self.db)
        .await
        .map_err(|err| OtpError::Internal(err.to_string()))?;

        Ok(())
    }

    async fn find(&self, args: &FindOtpArg) -> Result<Otp, OtpError> {
        let row = sqlx::query!(
            r#"
                SELECT * FROM otp WHERE otp = $1 AND trx_id = $2 AND created_by = $3
            "#,
            args.otp,
            args.trx_id,
            args.owner_id
        )
        .fetch_optional(&self.db)
        .await
        .map_err(|err| OtpError::Internal(err.to_string()))?
        .map(|otp| Otp {
            code: otp.otp,
            trx_id: otp.trx_id,
            category: otp.category,
            is_used: otp.used_at.is_some(),
            note: otp.note,
            expired_at: otp.expired_at,
            created_by: otp.created_by,
        })
        .ok_or(OtpError::NotFound)?;

        Ok(row)
    }

    async fn update_to_use(&self, args: &FindOtpArg) -> Result<(), OtpError> {
        let result = sqlx::query!(
            r#"
                UPDATE otp
                SET used_at = NOW()
                WHERE otp = $1
                  AND trx_id = $2
                  AND created_by = $3
                  AND used_at IS NULL
                "#,
            args.otp,
            args.trx_id,
            args.owner_id
        )
        .execute(&self.db)
        .await
        .map_err(|err| OtpError::Internal(err.to_string()))?;

        if result.rows_affected() == 0 {
            return Err(OtpError::NotFound);
        }

        Ok(())
    }
}
