CREATE TABLE roles (
                       id BIGINT AUTO_INCREMENT PRIMARY KEY,
                       name VARCHAR(50) NOT NULL
);

CREATE TABLE users (
                       id BIGINT AUTO_INCREMENT PRIMARY KEY,
                       email VARCHAR(255) NOT NULL UNIQUE,
                       name VARCHAR(255),
                       phone_number VARCHAR(50),
                       provider VARCHAR(50),
                       provider_id VARCHAR(255),
                       roles_id BIGINT,
                       created_at DATE,
                       CONSTRAINT fk_user_role FOREIGN KEY (roles_id) REFERENCES roles(id)
);
