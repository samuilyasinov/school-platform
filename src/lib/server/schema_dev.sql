/* Dynamic table: New data yearly archiving previous data */
/* Static table: Doesn't need to be filled yearly */

/* Static table; */
CREATE TABLE persons (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    birthday TEXT NOT NULL CHECK (date(birthday) = birthday),
    phone_number TEXT NOT NULL,
    address_id INTEGER NOT NULL REFERENCES addresses(id),
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(id),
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

/* Static table; Grants access to the software; */
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    display_name TEXT NOT NULL,
    handle TEXT NOT NULL UNIQUE,
    email_address TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
) STRICT;

/* Static table; */
CREATE TABLE sessions (
    id INTEGER PRIMARY KEY,
    token_hash TEXT NOT NULL UNIQUE,
    user_id INTEGER NOT NULL REFERENCES users(id),
    expires_at TEXT NOT NULL CHECK(datetime(expires_at) = expires_at),
    created_at TEXT NOT NULL CHECK(datetime(created_at) = created_at)
) STRICT;



/* Static table; */
CREATE TABLE subjects (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
) STRICT;

/* Dynamic table; */
CREATE TABLE applications (
    id INTEGER PRIMARY KEY,
    status TEXT NOT NULL CHECK (status IN ('pending', 'accepted', 'rejected')),
    person_id INTEGER NOT NULL REFERENCES persons(id),
    created_at TEXT NOT NULL CHECK (datetime(created_at) = created_at),
    UNIQUE (id, person_id, status)
) STRICT;

/* Dynamic table; */
CREATE TABLE enrollments (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(id),
    class_id INTEGER NOT NULL REFERENCES classes(id),
    enrolled_on TEXT NOT NULL CHECK (date(enrolled_on) = enrolled_on),
    left_on TEXT CHECK(left_on IS NULL OR date(left_on) = left_on),
    CHECK(left_on IS NULL OR left_on >= enrolled_on)
) STRICT;

/* Static table; */
CREATE TABLE qualifications (
    id INTEGER PRIMARY KEY,
    teacher_id INTEGER NOT NULL REFERENCES teachers(id),
    subject_id INTEGER NOT NULL REFERENCES subjects(id),
    UNIQUE (teacher_id, subject_id)
) STRICT;

/* Dynamic table; */
CREATE TABLE lessons (
    id INTEGER PRIMARY KEY,
    teacher_id INTEGER NOT NULL,
    substitute_teacher_id INTEGER REFERENCES teachers(id),
    subject_id INTEGER NOT NULL,
    class_id INTEGER NOT NULL REFERENCES classes(id),
    start_at TEXT NOT NULL CHECK(datetime(start_at) = start_at),
    end_at TEXT NOT NULL CHECK(datetime(end_at) = end_at),
    CHECK (start_at < end_at),
    CHECK (substitute_teacher_id IS NULL OR substitute_teacher_id != teacher_id),
    FOREIGN KEY (teacher_id, subject_id) REFERENCES teacher_subject(teacher_id, subject_id)
) STRICT;



/* Dynamic table; */
CREATE TABLE classes (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    academic_year_id INTEGER NOT NULL REFERENCES academic_years(id),
    course_id INTEGER NOT NULL REFERENCES courses(id),
    homeroom_teacher_id INTEGER NOT NULL REFERENCES teachers(id)
) STRICT;

/* Static table; */
CREATE TABLE courses (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    duration INTEGER NOT NULL
) STRICT;

/* Dynamic table; */
CREATE TABLE academic_years (
    id INTEGER PRIMARY KEY,
    start_on TEXT NOT NULL CHECK(date(start_on) = start_on),
    end_on TEXT NOT NULL CHECK(date(end_on) = end_on),
    CHECK (start_on < end_on)
) STRICT;
