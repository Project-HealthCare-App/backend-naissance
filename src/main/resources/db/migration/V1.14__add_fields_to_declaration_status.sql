ALTER TABLE declarations_status
ADD COLUMN creation DATETIME DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE declarations_status
ADD COLUMN comment TEXT;

ALTER TABLE declarations_status
ADD COLUMN agent_id INT;

ALTER TABLE declarations_status
ADD CONSTRAINT declarations_status_agent_fk
FOREIGN KEY (agent_id) REFERENCES profiles(id);
