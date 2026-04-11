alter table profiles add column active boolean;
alter table profiles add column roles_id int;
alter table profiles add constraint profiles_roles_fk foreign key (roles_id) references roles (id);