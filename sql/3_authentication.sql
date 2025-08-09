begin;

create role anon nologin ;
grant usage on schema public to anon;
grant select on all tables in schema public to anon;
grant insert, update on all tables in schema public to anon;

commit;