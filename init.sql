-- ==========================
-- Table: item
-- ==========================
CREATE TABLE item (
    id INTEGER PRIMARY KEY,
    part_number VARCHAR NOT NULL,
    "index" INTEGER NOT NULL,
    name VARCHAR NOT NULL,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR NOT NULL,
    last_modified_at TIMESTAMP NOT NULL,
    last_modified_by VARCHAR NOT NULL,
    status INTEGER NOT NULL,
    projects VARCHAR,
    erp_item VARCHAR
);

-- ==========================
-- Table: doc_type
-- ==========================
CREATE TABLE doc_type (
    id INTEGER PRIMARY KEY,
    extension VARCHAR
);

-- ==========================
-- Table: document
-- ==========================
CREATE TABLE document (
    id INTEGER PRIMARY KEY,
    doc_number VARCHAR NOT NULL,
    "index" INTEGER NOT NULL,
    name VARCHAR NOT NULL,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR NOT NULL,
    last_modified_at TIMESTAMP NOT NULL,
    last_modified_by VARCHAR NOT NULL,
    status INTEGER NOT NULL,
    projects VARCHAR,
    item INTEGER NOT NULL REFERENCES item(id),
    material INTEGER,
    doc_type INTEGER REFERENCES doc_type(id)
);

-- ==========================
-- Table: file
-- ==========================
CREATE TABLE file (
    id INTEGER PRIMARY KEY,
    blob_id VARCHAR,
    size INTEGER,
    doc_type INTEGER REFERENCES doc_type(id)
);

-- ==========================
-- Table: instance
-- ==========================
CREATE TABLE instance (
    id INTEGER PRIMARY KEY,
    parent_item INTEGER REFERENCES item(id),
    x_coordinate FLOAT,
    y_coordinate FLOAT,
    z_coordinate FLOAT,
    x_direction FLOAT,
    y_direction FLOAT,
    z_direction FLOAT
);

-- ==========================
-- Table: status
-- ==========================
CREATE TABLE status (
    id INTEGER PRIMARY KEY,
    material VARCHAR,
    density FLOAT
);

-- ==========================
-- Table: material
-- ==========================
CREATE TABLE material (
    id INTEGER PRIMARY KEY,
    status VARCHAR
);

-- ==========================
-- Table: users
-- ==========================
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    username VARCHAR,
    password VARCHAR,
    first_name VARCHAR,
    last_name VARCHAR,
    roles VARCHAR,
    created_at TIMESTAMP,
    active BOOLEAN,
    department INTEGER,
    email VARCHAR
);

-- ==========================
-- Table: department
-- ==========================
CREATE TABLE department (
    id INTEGER PRIMARY KEY,
    name VARCHAR,
    country VARCHAR,
    state TIMESTAMP,
    city BOOLEAN,
    zipcode VARCHAR,
    adddress VARCHAR
);

-- ==========================
-- Table: roles
-- ==========================
CREATE TABLE roles (
    id INTEGER PRIMARY KEY,
    role VARCHAR
);

-- ==========================
-- Table: project
-- ==========================
CREATE TABLE project (
    id INTEGER PRIMARY KEY,
    proj_name VARCHAR
);

-- ==========================
-- Table: project_rights
-- ==========================
CREATE TABLE project_rights (
    proj_name INTEGER REFERENCES project(id),
    username INTEGER REFERENCES users(id)
);
