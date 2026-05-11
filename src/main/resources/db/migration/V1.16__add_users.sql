
insert into profiles (first_name, last_name, password, email,active, roles_id)
values ('Agent', 'Adriel.tech', '$2a$10$KsSrqyDSk0yYdmyv/R9aQOybQibFEid7JbFsUWqhJL9C0OFsnswxS', 'agent@adriel.tech', true, (select id from roles where name ='Agent')),
       ('Admin', 'Adriel.tech', '$2a$10$KsSrqyDSk0yYdmyv/R9aQOybQibFEid7JbFsUWqhJL9C0OFsnswxS', 'admin@adriel.tech', true,  (select id from roles where name ='ADMINISTRATOR'));