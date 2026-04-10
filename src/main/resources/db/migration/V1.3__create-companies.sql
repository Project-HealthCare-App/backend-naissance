CREATE TABLE companies (
	id int auto_increment primary key,
	name varchar (255) ,
	description text,
    address_id int ,
    creation datetime not null default current_timestamp,
    constraint companies_address_fk foreign key (address_id) references addresses (id)
);