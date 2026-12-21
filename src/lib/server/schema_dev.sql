/* Dynamic table: New data yearly archiving previous data */
/* Static table: Doesn't need to be filled yearly */

/* Static table; */
CREATE TABLE localities (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    postal_code TEXT NOT NULL,
    name TEXT NOT NULL
);

/* Static table; */
CREATE TABLE addresses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    street TEXT NOT NULL,
    house_number TEXT NOT NULL,
    locality_id INTEGER NOT NULL REFERENCES localities(id)
);

/* Static table; */
CREATE TABLE buildings (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    address_id INTEGER NOT NULL REFERENCES addresses(id)
);

/* Static table; */
CREATE TABLE floors (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    level INTEGER NOT NULl,
    building_id INTEGER NOT NULL REFERENCES buildings(id)
);

/* Static table; */
CREATE TABLE rooms (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    designation TEXT NOT NULL,
    floor_id INTEGER NOT NULL REFERENCES floors(id)
);

/* Static table; Grants access to the software; */
CREATE TABLE users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    display_name TEXT NOT NULL,
    handle TEXT NOT NULL UNIQUE,
    email_address TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL
);

/* Static table; */
CREATE TABLE persons (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    birthday DATE NOT NULL,
    phone_number TEXT NOT NULL,
    address_id INTEGER NOT NULL REFERENCES addresses(id),
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);


/* Static table; */
CREATE TABLE teachers (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    person_id INTEGER NOT NULL UNIQUE REFERENCES persons(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

/* Dynamic table; */
CREATE TABLE applications (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    status TEXT NOT NULL CHECK (status IN ('pending', 'accepted', 'rejected')),
    person_id INTEGER NOT NULL REFERENCES persons(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (id, person_id, status)
);

/* Static table; */
CREATE TABLE students (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    person_id INTEGER NOT NULL UNIQUE REFERENCES persons(id),
    application_id INTEGER,
    application_status TEXT NOT NULL DEFAULT 'accepted' CHECK (application_status = 'accepted'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (application_id, person_id, application_status) REFERENCES applications(id, person_id, status)
);

/* Static table; */
CREATE TABLE sessions (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    token_hash TEXT NOT NULL UNIQUE,
    user_id INTEGER NOT NULL REFERENCES users(id),
    expires_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);



/* Static table; */
CREATE TABLE subjects (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

/* Static table; */
CREATE TABLE schools (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL UNIQUE,
    short_name TEXT NOT NULL,
    school_type TEXT NOT NULL,
    phone_number TEXT NOT NULL,
    email_address TEXT NOT NULL,
    website_url TEXT NOT NULL,
    timezone TEXT NOT NULL,
    address_id INTEGER NOT NULL REFERENCES addresses(id)
);

/* Dynamic table; */
CREATE TABLE academic_years (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_on DATE NOT NULL,
    end_on DATE NOT NULL,
    CHECK (start_on < end_on)
);

/* Static table; */
CREATE TABLE courses (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    duration INTEGER NOT NULL
);

/* Dynamic table; */
CREATE TABLE classes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    school_id INTEGER NOT NULL REFERENCES schools(id),
    academic_year_id INTEGER NOT NULL REFERENCES academic_years(id),
    course_id INTEGER NOT NULL REFERENCES courses(id),
    homeroom_teacher_id INTEGER NOT NULL REFERENCES teachers(id)
);

/* Dynamic table; */
CREATE TABLE enrollments (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(id),
    class_id INTEGER NOT NULL REFERENCES classes(id),
    enrolled_on DATE NOT NULL,
    left_on DATE,
    CHECK (left_on IS NULL OR left_on >= enrolled_on)
);

/* Static table; */
CREATE TABLE qualifications (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    teacher_id INTEGER NOT NULL REFERENCES teachers(id),
    subject_id INTEGER NOT NULL REFERENCES subjects(id),
    UNIQUE (teacher_id, subject_id)
);

/* Dynamic table; */
CREATE TABLE lessons (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    teacher_id INTEGER NOT NULL,
    substitute_teacher_id INTEGER REFERENCES teachers(id),
    subject_id INTEGER NOT NULL,
    class_id INTEGER NOT NULL REFERENCES classes(id),
    start_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    end_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (start_at < end_at),
    CHECK (substitute_teacher_id IS NULL OR substitute_teacher_id != teacher_id),
    FOREIGN KEY (teacher_id, subject_id) REFERENCES qualifications(teacher_id, subject_id)
);
