INSERT INTO companies (`name`, `address_id`) VALUES
  ('cupidatat dor el at', (SELECT ID FROM addresses WHERE tag = 'COMPANY' LIMIT 1)),
  ('aliquator toste', (SELECT ID FROM addresses WHERE tag = 'COMPANY' LIMIT 1)),
  ('veniaming pullup', (SELECT ID FROM addresses WHERE tag = 'COMPANY' LIMIT 1));