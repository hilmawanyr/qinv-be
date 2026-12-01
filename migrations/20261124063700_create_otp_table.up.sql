-- Add up migration script here
create table otp (
    id serial not null primary key,
    otp varchar(6) not null,
    trx_id varchar(32) not null,
    category varchar(30) not null,
    expired_at timestamptz not null,
    used_at timestamptz,
    note text,
    created_at timestamptz default current_timestamp,
    created_by uuid not null,
    updated_at timestamptz,
    updated_by uuid
);

create unique index idx_find_otp on otp(otp,trx_id,created_by);
