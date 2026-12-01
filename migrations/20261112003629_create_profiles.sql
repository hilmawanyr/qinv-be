-- Add migration script here
create table profiles (
    user_id uuid not null primary key,
    name varchar(120) not null,
    email varchar(120) not null,
    email_verified_at timestamptz,
    phone varchar(20),
    phone_verified_at timestamptz,
    avatar varchar(120),
    created_at timestamptz default current_timestamp,
    created_by uuid,
    updated_at timestamptz,
    updated_by uuid
);

create index idx_user_id on profiles(user_id);
create index idx_phone on profiles(phone);
create index idx_email on profiles(email);
