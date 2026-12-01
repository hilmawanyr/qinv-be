-- Add migration script here
create table users (
    id uuid not null PRIMARY KEY,
    username varchar(120) not null UNIQUE,
    password varchar(100) not null,
    status text not null DEFAULT 'active',
    remarks text,
    token text,
    salt varchar(32),
    remember_me boolean DEFAULT false,
    last_login timestamptz,
    created_at timestamptz DEFAULT current_timestamp,
    created_by uuid,
    updated_at timestamptz,
    updated_by uuid,
    constraint user_status_check check (status in ('active','inactive','suspended'))
);

create index idx_users_username ON users (username);
