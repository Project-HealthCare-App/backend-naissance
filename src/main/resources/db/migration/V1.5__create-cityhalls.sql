CREATE TABLE cityhalls (
	id int auto_increment primary key,
	name varchar (100) ,
	description text,
    address_id int ,
    creation datetime not null default current_timestamp,
    constraint cityhalls_address_fk foreign key (address_id) references addresses (id)
);