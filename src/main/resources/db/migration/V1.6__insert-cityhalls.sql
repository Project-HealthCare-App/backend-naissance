INSERT INTO cityhalls (`name`, `address_id`) VALUES
  ('excepteur test', (SELECT ID FROM addresses WHERE tag = 'CITY_HALL' LIMIT 1)),
  ('occaecator delete', (SELECT ID FROM addresses WHERE tag = 'CITY_HALL' LIMIT 1)),
  ('aliquatinging tor', (SELECT ID FROM addresses WHERE tag = 'CITY_HALL' LIMIT 1));
