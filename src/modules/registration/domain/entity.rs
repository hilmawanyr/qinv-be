use uuid::Uuid;

pub struct Registration {
    pub id: Uuid,
    pub name: String,
    pub email: String,
    pub password: String,
    pub trx_id: String,
}
