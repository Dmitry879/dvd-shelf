CREATE DATABASE IF NOT EXISTS dvd_shelf;
USE dvd_shelf;

CREATE TABLE genres (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE dvds (
    id BIGINT NOT NULL AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    bonus_materials TEXT NOT NULL,
    num_discs INT NOT NULL,
    runtime VARCHAR(50) NOT NULL,
    specifications TEXT NOT NULL,
    release_date DATETIME NOT NULL,
    arrival_date DATETIME NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    image_path TEXT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE dvds_genres (
    dvd_id BIGINT NOT NULL,
    genre_id INT NOT NULL,
    PRIMARY KEY (dvd_id, genre_id),
    INDEX genre_id_idx (genre_id),
    CONSTRAINT dvd_id
        FOREIGN KEY (dvd_id)
        REFERENCES dvds (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT genre_id
        FOREIGN KEY (genre_id)
        REFERENCES genres (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE inventory (
    dvd_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (dvd_id),
    CONSTRAINT fk_inventory_dvd_id
        FOREIGN KEY (dvd_id)
        REFERENCES dvds (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE roles (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    PRIMARY KEY (id),
    UNIQUE INDEX name_UNIQUE (name)
);

CREATE TABLE accounts (
    id BIGINT NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(500) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role_id INT NOT NULL,
    PRIMARY KEY (id),
    UNIQUE INDEX username_UNIQUE (username),
    UNIQUE INDEX email_UNIQUE (email),
    INDEX role_id_idx (role_id),
    CONSTRAINT role_id
        FOREIGN KEY (role_id)
        REFERENCES roles (id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE customers (
    account_id BIGINT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATETIME NOT NULL,
    phone VARCHAR(50) NOT NULL,
    address VARCHAR(500) NOT NULL,
    PRIMARY KEY (account_id),
    CONSTRAINT fk_customers_account
        FOREIGN KEY (account_id)
        REFERENCES accounts (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE employees (
    account_id BIGINT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATETIME NOT NULL,
    phone VARCHAR(50) NOT NULL,
    address VARCHAR(500) NOT NULL,
    PRIMARY KEY (account_id),
    CONSTRAINT fk_employees_account
        FOREIGN KEY (account_id)
        REFERENCES accounts (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);