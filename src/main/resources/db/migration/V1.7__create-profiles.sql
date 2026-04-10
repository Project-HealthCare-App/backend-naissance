create table profiles (
	id int auto_increment primary key,
    civility varchar (100),
    first_name varchar (255),
    last_name varchar (255),
    password varchar (255),
    email varchar (200) unique,
    phone varchar (35) unique,
    creation datetime not null default current_timestamp,

    addresses_id int ,
    constraint profiles_address_fk foreign key (addresses_id) references addresses (id),

    cityhalls_id int ,
    constraint profiles_cityhalls_fk foreign key (cityhalls_id) references cityhalls (id)
);