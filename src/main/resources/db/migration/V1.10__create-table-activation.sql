CREATE TABLE activations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(200),
    active BOOLEAN NOT NULL DEFAULT FALSE,
    creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    desactivation DATETIME,
    profiles_id INT,
    CONSTRAINT activations_profiles_fk
        FOREIGN KEY (profiles_id) REFERENCES profiles(id)
);