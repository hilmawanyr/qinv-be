-- Add up migration script here
create table registrations (
    id uuid not null primary key,
    name varchar(125) not null,
    email varchar(125) not null,
    password varchar(60) not null,
    trx_id varchar(255) not null,
    activated_at timestamptz,
    created_at timestamptz default current_timestamp,
    created_by uuid not null,
    updated_at timestamptz,
    updated_by uuid
);

create index idx_trx_id on registrations(trx_id);
