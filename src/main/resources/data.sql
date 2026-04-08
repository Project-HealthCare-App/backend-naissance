
INSERT INTO addresses (`tag`, `street`, `zip`, `city`, `country`) VALUES
  ('CITY_HALL', '591 Elmwood Avenue', 548, 'Hayden', 'South Carolina'),
  ('CITY_HALL', '333 Oxford Street', 446, 'Kempton', 'Northern Mariana Islands'),
  ('CITY_HALL', '958 Schenectady Avenue', 273, 'Waumandee', 'Idaho'),
  ('COMPANY', '272 Oxford Walk', 897, 'Stewartville', 'Oregon'),
  ('CITY_HALL', '743 Perry Place', 191, 'Ribera', 'Guam');


INSERT INTO companies (`name`, `address_id`) VALUES
  ('cupidatat dor el at', (SELECT ID FROM addresses WHERE tag = 'COMPANY' LIMIT 1)),
  ('aliquator toste', (SELECT ID FROM addresses WHERE tag = 'COMPANY' LIMIT 1)),
  ('veniaming pullup', (SELECT ID FROM addresses WHERE tag = 'COMPANY' LIMIT 1));

INSERT INTO cityhalls (`name`, `address_id`) VALUES
  ('excepteur test', (SELECT ID FROM addresses WHERE tag = 'CITY_HALL' LIMIT 1)),
  ('occaecator delete', (SELECT ID FROM addresses WHERE tag = 'CITY_HALL' LIMIT 1)),
  ('aliquatinging tor', (SELECT ID FROM addresses WHERE tag = 'CITY_HALL' LIMIT 1));
