/* Dynamic table: New data yearly archiving previous data */
/* Static table: Doesn't need to be filled yearly */

/* Static table; */
CREATE TABLE persons (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    birthday TEXT NOT NULL CHECK(date(birthday) = birthday),
    email_address TEXT NOT NULL,
    phone_number TEXT NOT NULL,
    address_id INTEGER NOT NULL REFERENCES addresses(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    created_at TEXT NOT NULL CHECK (datetime(created_at) = created_at),
    updated_at TEXT NOT NULL CHECK (datetime(updated_at) = updated_at)
) STRICT;

/* Static table; */
CREATE TABLE addresses (
    id INTEGER PRIMARY KEY,
    street TEXT NOT NULL,
    house_number TEXT NOT NULL,
    locality_id INTEGER NOT NULL REFERENCES localities(id)
) STRICT;

/* Static table; */
CREATE TABLE localities (
    id INTEGER PRIMARY KEY,
    postal_code TEXT NOT NULL,
    name TEXT NOT NULL
) STRICT;

/* Static table; */
CREATE TABLE teachers (
    id INTEGER PRIMARY KEY,
    person_id INTEGER NOT NULL UNIQUE REFERENCES persons(id),
    created_at TEXT NOT NULL CHECK (datetime(created_at) = created_at)
) STRICT;

/* Static table; */
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    person_id INTEGER NOT NULL UNIQUE REFERENCES persons(id),
    application_id INTEGER,
    application_status TEXT NOT NULL DEFAULT 'accepted' CHECK (application_status = 'accepted'),
    created_at TEXT NOT NULL CHECK (datetime(created_at) = created_at),
    FOREIGN KEY (application_id, person_id, application_status) REFERENCES applications(id, person_id, status)
) STRICT;
