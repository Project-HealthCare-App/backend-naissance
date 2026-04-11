-- Créer la table roles
CREATE TABLE roles (
	id int auto_increment primary key,
	name varchar (255),
    descriptions text,
    creation datetime not null default current_timestamp
);

insert into roles (name, descriptions) values
('ADMINISTRATOR', 'Gestionnaire de lapplication'),
('AGENT', 'employer de mairie'),
('PUBLIC', 'civil');

-- Créer la table permissions
CREATE TABLE permissions (
	id int auto_increment primary key,
	name varchar (255),
    descriptions text,
    creation datetime not null default current_timestamp
);

insert into permissions (name, descriptions)
values      ('AGENT_CREATE', 'Ecriture'),
            ('AGENT_READ', 'Lecture'),
            ('AGENT_UPDATE', 'Mise à jour'),
            ('AGENT_DELETE', 'Supprimer'),

            ('ADMINISTRATOR_CREATE', 'Ecriture'),
            ('ADMINISTRATOR_READ', 'Lecture'),
            ('ADMINISTRATOR_UPDATE', 'Mise à jour'),
            ('ADMINISTRATOR_DELETE', 'Supprimer'),

            ('PUBLIC_CREATE', 'Ecriture'),
            ('PUBLIC_READ', 'Lecture'),
            ('PUBLIC_UPDATE', 'Mise à jour'),
            ('PUBLIC_DELETE', 'Supprimer'),

            ('PROFILE_CREATE', 'Ecriture'),
            ('PROFILE_READ', 'Lecture'),
            ('PROFILE_UPDATE', 'Mise à jour'),
            ('PROFILE_DELETE', 'Supprimer'),

            ('DECLARATION_CREATE', 'Ecriture'),
            ('DECLARATION_READ', 'Lecture'),
            ('DECLARATION_UPDATE', 'Mise à jour'),
            ('DECLARATION_DELETE', 'Supprimer'),

            ('REQUEST_CREATE', 'Ecriture'),
            ('REQUEST_READ', 'Lecture'),
            ('REQUEST_UPDATE', 'Mise à jour'),
            ('REQUEST_DELETE', 'Supprimer');


-- Créer la table roles_permissions
CREATE TABLE roles_permissions (
	id int auto_increment primary key,
    roles_id int,
    permissions_id int,
    constraint roles_permissions_roles_fk foreign key (roles_id) references roles (id),
    constraint roles_permissions_permissions_fk foreign key (permissions_id) references permissions (id),
    constraint unique_roles_permissions unique (roles_id, permissions_id)
);


insert into roles_permissions (roles_id, permissions_id)
values
            -- Administrator
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='AGENT_CREATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='AGENT_READ')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='AGENT_UPDATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='AGENT_DELETE')),

            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='ADMINISTRATOR_CREATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='ADMINISTRATOR_READ')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='ADMINISTRATOR_UPDATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='ADMINISTRATOR_DELETE')),

            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='PUBLIC_READ')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='PUBLIC_UPDATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='PUBLIC_DELETE')),

            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='PROFILE_READ')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='PROFILE_UPDATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='PROFILE_DELETE')),

            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='DECLARATION_CREATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='DECLARATION_READ')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='DECLARATION_UPDATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='DECLARATION_DELETE')),

            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='REQUEST_CREATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='REQUEST_READ')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='REQUEST_UPDATE')),
            ((select id from roles where name ='ADMINISTRATOR'),(select id from permissions where name ='REQUEST_DELETE')),

            -- Agent
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='AGENT_CREATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='AGENT_READ')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='AGENT_UPDATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='AGENT_DELETE')),

            ((select id from roles where name ='AGENT'),(select id from permissions where name ='PUBLIC_READ')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='PUBLIC_UPDATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='PUBLIC_DELETE')),

            ((select id from roles where name ='AGENT'),(select id from permissions where name ='PROFILE_READ')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='PROFILE_UPDATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='PROFILE_DELETE')),

            ((select id from roles where name ='AGENT'),(select id from permissions where name ='DECLARATION_CREATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='DECLARATION_READ')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='DECLARATION_UPDATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='DECLARATION_DELETE')),

            ((select id from roles where name ='AGENT'),(select id from permissions where name ='REQUEST_CREATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='REQUEST_READ')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='REQUEST_UPDATE')),
            ((select id from roles where name ='AGENT'),(select id from permissions where name ='REQUEST_DELETE')),

            -- Public

            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='PROFILE_READ')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='PROFILE_UPDATE')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='PROFILE_DELETE')),

            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='DECLARATION_CREATE')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='DECLARATION_READ')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='DECLARATION_UPDATE')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='DECLARATION_DELETE')),

            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='REQUEST_CREATE')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='REQUEST_READ')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='REQUEST_UPDATE')),
            ((select id from roles where name ='PUBLIC'),(select id from permissions where name ='REQUEST_DELETE'))

;