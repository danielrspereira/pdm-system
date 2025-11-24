-- ==========================
-- Table: status
-- ==========================
CREATE TABLE status (
    id SERIAL PRIMARY KEY,
    name VARCHAR(20)
);

-- ==========================
-- Table: erp_item
-- ==========================
CREATE TABLE erp_item (
    id SERIAL PRIMARY KEY,
    number VARCHAR(50),
    name VARCHAR(100)
);

-- ==========================
-- Table: item
-- ==========================
CREATE TABLE item (
    id SERIAL PRIMARY KEY,
    number INTEGER GENERATED ALWAYS AS IDENTITY,
    "index" INTEGER NOT NULL,
    name VARCHAR NOT NULL,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR NOT NULL,
    last_modified_at TIMESTAMP NOT NULL,
    last_modified_by VARCHAR NOT NULL,
    status INTEGER NOT NULL,
    CONSTRAINT fk_status
            FOREIGN KEY (status)
            REFERENCES status (id)
            ON UPDATE CASCADE
            ON DELETE SET NULL,
    projects VARCHAR(50),
    erp_item INTEGER,
    CONSTRAINT fk_erp_item
            FOREIGN KEY (erp_item)
            REFERENCES erp_item (id)
            ON UPDATE CASCADE
            ON DELETE SET NULL
);

-- ==========================
-- Table: doc_type
-- ==========================
CREATE TABLE doc_type (
    id SERIAL PRIMARY KEY,
    extension VARCHAR(5)
);


-- ==========================
-- Table: material
-- ==========================
CREATE TABLE material (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    density float
);

-- ==========================
-- Table: document
-- ==========================
CREATE TABLE document (
    id SERIAL PRIMARY KEY,
    doc_number INTEGER GENERATED ALWAYS AS IDENTITY,
    "index" INTEGER NOT NULL,
    name VARCHAR NOT NULL,
    created_at TIMESTAMP NOT NULL,
    created_by INTEGER NOT NULL,
    CONSTRAINT fk_user
        FOREIGN KEY ("user")
        REFERENCES user (id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    last_modified_at TIMESTAMP NOT NULL,
    last_modified_by VARCHAR NOT NULL,
    status INTEGER NOT NULL,
    projects VARCHAR,
    item INTEGER NOT NULL,
    CONSTRAINT fk_item
            FOREIGN KEY (item)
            REFERENCES item (id)
            ON UPDATE CASCADE
            ON DELETE SET NULL,
    material INTEGER,
    CONSTRAINT fk_material
        FOREIGN KEY (material)
        REFERENCES material (id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    doc_type INTEGER REFERENCES doc_type(id)
);

-- ==========================
-- Table: file
-- ==========================
CREATE TABLE file (
    id SERIAL PRIMARY KEY,
    blob_id VARCHAR(100),
    size INTEGER,
    doc_type INTEGER REFERENCES doc_type(id)
);

-- ==========================
-- Table: instance
-- ==========================
CREATE TABLE instance (
    id SERIAL PRIMARY KEY,
    parent_item INTEGER REFERENCES item(id),
    x_coordinate FLOAT,
    y_coordinate FLOAT,
    z_coordinate FLOAT,
    x_direction FLOAT,
    y_direction FLOAT,
    z_direction FLOAT
);

-- ==========================
-- Table: department
-- ==========================
CREATE TABLE department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(10),
    country VARCHAR(50),
    state VARCHAR(50),
    city VARCHAR(50),
    zipcode VARCHAR(10),
    address VARCHAR(50)
);

-- ==========================
-- Table: user
-- ==========================
CREATE TABLE user (
    id SERIAL PRIMARY KEY,
    username VARCHAR(20),
    password VARCHAR(50),
    first_name VARCHAR(25),
    last_name VARCHAR(25),
    roles VARCHAR,
    created_at TIMESTAMP,
    active BOOLEAN,
    email VARCHAR(100),
    department INTEGER,
    CONSTRAINT fk_department
        FOREIGN KEY (department)
        REFERENCES department (id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

-- ==========================
-- Table: roles
-- ==========================
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(10)
);

-- ==========================
-- Table: project
-- ==========================
CREATE TABLE project (
    id SERIAL PRIMARY KEY,
    proj_name VARCHAR(10)
);

-- ==========================
-- Table: project_rights
-- ==========================
CREATE TABLE project_rights (
    proj_name INTEGER REFERENCES project(id),
    username INTEGER REFERENCES "user"(id)
);
