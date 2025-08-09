begin;

create table if not exists store
(
    id         serial primary key,
    name       varchar not null,
    address    varchar not null,
    created_at timestamp without time zone default now()
);
comment on table store is 'Physical pet store building';
comment on column store.id is 'Numeric representation of the store';
comment on column store.name is 'Name of the store';
comment on column store.address is 'Full address';
comment on column store.created_at is 'When was it built';

create table if not exists owner
(
    uuid       uuid primary key            default gen_random_uuid(),
    name       varchar not null,
    age        integer,
    created_at timestamp without time zone default now(),
    updated_at timestamp without time zone
);

comment on table owner is 'Pet owner';
comment on column owner.uuid is 'Owner uuid';
comment on column owner.name is 'Owner name';
comment on column owner.age is 'Age they chose to reveal';
comment on column owner.created_at is 'Date time of the registration';
comment on column owner.updated_at is 'Date time of the last update';

create table if not exists pet
(
    uuid          uuid primary key            default gen_random_uuid(),
    name          varchar        not null,
    is_neutered   boolean,
    registered_at timestamp without time zone default now(),
    price         numeric(19, 2) not null,
    owner_id      uuid references owner (uuid),
    store_id   serial references store (id)
);

comment on table pet is 'Pet certificate of ownership';
comment on column pet.uuid is 'Pet uuid';
comment on column pet.name is 'Pet name';
comment on column pet.is_neutered is 'Defines if something is missing';
comment on column pet.registered_at is 'Day of the birth, usually';
comment on column pet.price is 'Selling price for this particular entity';
comment on column pet.owner_id is 'Who is pets owner';
comment on column pet.store_id is 'Where was the certificate issued at';


create table if not exists tag
(
    name        varchar primary key,
    description text
);

comment on table tag is 'Pet characteristic';
comment on column tag.name is 'Tag name';
comment on column tag.description is 'Tag description';

create table if not exists pet_tags
(
    id       serial primary key,
    tag_name varchar references tag (name),
    pet_uuid uuid references pet (uuid)
);

comment on table pet_tags is 'Manages M:N relation between tags and pets';
comment on column pet_tags.id is 'Numeric representation of the relation';
comment on column pet_tags.id is '';
comment on column pet_tags.tag_name is 'Tag foreign key';
comment on column pet_tags.pet_uuid is 'Pet uuid foreign key';

commit;