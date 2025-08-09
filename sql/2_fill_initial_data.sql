begin;

insert into store(name, address)
values ('Big store', 'Who knows where, Some city, Country XYZ'),
       ('Tiny store', 'Nearby, Some city, Country XYZ'),
       ('Black market store', 'You know where, Everywhere, Country XYZ'),
       ('Offshore store', 'Remote island, Kuala lumpur, Malaysia'),
       ('Alien store', 'Area 51, Floor -12, Nebraska');

insert into owner(name, age, created_at, updated_at)
VALUES ('John Doe', 24, now() - interval '2 months', now()),
       ('Jane Doe', 18, now() - interval '3 years', now()),
       ('Agent 47', 35, now() - interval '1 day', now());

insert into tag(name, description)
VALUES ('Energetic', 'Too much energy, only for those who dont mind long walks'),
       ('Lazy', 'Rarely requires walks'),
       ('Chonky', 'Feed me. Often'),
       ('Nightly type', 'For no reason active at night'),
       ('Needs company', 'Doesnt like to be alone');

insert into pet(name, is_neutered, registered_at, price, store_id, owner_id)
VALUES ('Chonker', false, now() - (floor(random() * 100 + 1)) * interval '1 day', 100, 1, null),
       ('Mr. Pawlicious', true, now() - (floor(random() * 100 + 1)) * interval '1 day', 75, 1, null),
       ('Woofster', false, now() - (floor(random() * 100 + 1)) * interval '1 day', 420, 2,
        (select uuid from owner limit 1)),
       ('Barker', true, now() - (floor(random() * 100 + 1)) * interval '1 day', 370, 3, null),
       ('Slowtoise', false, now() - (floor(random() * 100 + 1)) * interval '1 day', 45, 1,
        (select uuid from owner limit 1)),
       ('Fluffball the third', false, now() - (floor(random() * 100 + 1)) * interval '1 day', 95, 1, null);

insert into pet_tags(tag_name, pet_uuid) VALUES
                                             ('Energetic', (select uuid from pet where name like 'Chonker' limit 1)),
                                             ('Nightly type', (select uuid from pet where name like 'Chonker' limit 1)),
                                             ('Chonky', (select uuid from pet where name like 'Woofster' limit 1));


commit;