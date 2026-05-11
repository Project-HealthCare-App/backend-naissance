-- Créer la table declarations
CREATE TABLE declarations (
	id int auto_increment primary key,
    name varchar (255) ,
    description text,
    comment text,

    company_id int ,
    child_id int ,
    first_parent_id int ,
    second_parent_id int ,
    registered datetime default current_timestamp,

    constraint declarations_company_fk foreign key (company_id) references companies (id),
    constraint declarations_child_fk foreign key (child_id) references profiles (id),
    constraint declarations_first_parent_fk foreign key (first_parent_id) references profiles (id),
    constraint declarations_second_parent_fk foreign key (second_parent_id) references profiles (id)
);

-- Créer la table declarations_status
CREATE TABLE declarations_status (
	id int auto_increment primary key,
    status_id int ,
    declaration_id int ,

    constraint declarations_status_status_fk foreign key (status_id) references status (id),
    constraint declarations_status_declaration_fk foreign key (declaration_id) references declarations (id)
);