-- utiliser la base de donnée créer
USE `db-naissance`;

-- Supprimer les tables si elles existes
drop table if exists births;
drop table if exists declarations;
drop table if exists requests;
drop table if exists role_permission;
drop table if exists permissions;
drop table if exists profiles;
drop table if exists roles;
drop table if exists companies;
drop table if exists cityhalls;
drop table if exists addresses;
drop table if exists status;



-- Créer la table roles
CREATE TABLE roles (
	id int auto_increment primary key,
	label varchar (100) unique,
    descriptions text,
    creation datetime not null default current_timestamp
);

-- Créer la table permissions
CREATE TABLE permissions (
	id int auto_increment primary key,
	label varchar (100) unique,
    descriptions text,
    creation datetime not null default current_timestamp
);

-- Créer la table role_permission
CREATE TABLE role_permission (
	id int auto_increment primary key,
    roles_id int,
    permissions_id int,
    creation datetime not null default current_timestamp,
    constraint role_permission_roles_fk foreign key (roles_id) references roles (id),
    constraint role_permission_permissions_fk foreign key (permissions_id) references permissions (id)
);


-- Créer la table address
create table addresses (
	id int auto_increment primary key ,
    tag varchar(30),
    zip varchar(30),
	street varchar (255),
    city varchar (200),
    country varchar (100),
    creation datetime not null default current_timestamp
);

-- Créer la table status
CREATE TABLE status (
	id int auto_increment primary key,
	label varchar (100) ,
    creation datetime not null default current_timestamp
);

-- Créer la table companies
CREATE TABLE companies (
	id int auto_increment primary key,
	name varchar (255) ,
	description text,
    address_id int ,
    creation datetime not null default current_timestamp,
    constraint companies_address_fk foreign key (address_id) references addresses (id)
);

-- Créer la table cityhalls
CREATE TABLE cityhalls (
	id int auto_increment primary key,
	name varchar (100) ,
	description text,
    address_id int ,
    creation datetime not null default current_timestamp,
    constraint cityhalls_address_fk foreign key (address_id) references addresses (id)
);

-- Créer la table births
CREATE TABLE births (
	id int auto_increment primary key,
	name varchar (100) ,
    companies_id int ,
    creation datetime not null default current_timestamp,
    constraint births_companies_fk foreign key (companies_id) references companies (id)
);

-- Créer la table profiles
create table profiles (
	id int auto_increment primary key,
    civility varchar (100),
    first_name varchar (255),
    last_name varchar (255),
    password varchar (255),
    email varchar (200) unique,
    phone varchar (35) unique,
    creation datetime not null default current_timestamp,
    roles_id int ,
    constraint profiles_role_fk foreign key (roles_id) references roles (id),

    addresses_id int ,
    constraint profiles_address_fk foreign key (addresses_id) references addresses (id),

    cityhalls_id int ,
    constraint profiles_cityhalls_fk foreign key (cityhalls_id) references cityhalls (id)
);


-- Créer la table declarations
CREATE TABLE declarations (
	id int auto_increment primary key,
	status_id int ,
    companies_id int ,
    profiles_id int ,
    creation datetime not null default current_timestamp,

    constraint declarations_status_fk foreign key (status_id) references status (id),
    constraint declarations_companies_fk foreign key (companies_id) references companies (id),
    constraint declarations_profiles_fk foreign key (profiles_id) references profiles (id)
);

-- Créer la table requests
CREATE TABLE requests (
	id int auto_increment primary key,
	status_id int ,
    companies_id int ,
    profiles_id int ,
    creation datetime not null default current_timestamp,

    constraint requests_status_fk foreign key (status_id) references status (id),
    constraint requests_companies_fk foreign key (companies_id) references companies (id),
    constraint requests_profiles_fk foreign key (profiles_id) references profiles (id)
);