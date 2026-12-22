-- CREATE TABLE departments (
--     department_id SERIAL PRIMARY KEY, --value cannot be null and it must be unique 
--     department_name VARCHAR(50) NOT NULL --"sales"
-- );

-- INSERT INTO departments (department_name)
-- VALUES ('Sales'), ('Marketing'), ('Finance'), ('Human Resources'), ('IT');

-- SELECT * FROM departments;

--DDL (Data Definition Language) commands are used to define and manage database structures, such as tables, indexes, and constraints.

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    bio TEXT,
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active'
                    CHECK (employee_status IN ('active', 'inactive', 'terminated')),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)

);

INSERT INTO employees (
    first_name,
    last_name,
    email,
    phone,
    bio,
    job_title,
    salary,
    is_active,
    hire_date,
    last_login,
    employee_status,
    department_id,
    manager_id
)
VALUES
(
    'Rahul', 'Sharma', 'rahul.sharma@example.com',
    '9876543210', 'Senior software developer',
    'Software Engineer', 75000, TRUE,
    '2023-01-15', CURRENT_TIMESTAMP, 'active', 5, NULL
),
(
    'Priya', 'Verma', 'priya.verma@example.com',
    '9876543211', 'Frontend development specialist',
    'Frontend Developer', 65000, TRUE,
    '2023-03-20', CURRENT_TIMESTAMP, 'active', 5, 1
),
(
    'Amit', 'Kumar', 'amit.kumar@example.com',
    '9876543212', 'Backend development specialist',
    'Backend Developer', 70000, TRUE,
    '2022-08-10', CURRENT_TIMESTAMP, 'active', 5, 1
),
(
    'Sneha', 'Gupta', 'sneha.gupta@example.com',
    '9876543213', 'Human resource professional',
    'HR Manager', 80000, TRUE,
    '2021-05-12', CURRENT_TIMESTAMP, 'active', 4, NULL
),
(
    'Vikram', 'Singh', 'vikram.singh@example.com',
    '9876543214', 'Database administrator',
    'Database Administrator', 72000, TRUE,
    '2023-06-01', CURRENT_TIMESTAMP, 'active', 5, 1
),
(
    'Anjali', 'Mehta', 'anjali.mehta@example.com',
    '9876543215', 'UI and UX designer',
    'UI UX Designer', 55000, TRUE,
    '2024-02-15', CURRENT_TIMESTAMP, 'active', 4, 4
),
(
    'Rohit', 'Yadav', 'rohit.yadav@example.com',
    '9876543216', 'Marketing campaign specialist',
    'Marketing Executive', 45000, TRUE,
    '2022-11-10', CURRENT_TIMESTAMP, 'active', 2, 4
),
(
    'Neha', 'Agarwal', 'neha.agarwal@example.com',
    '9876543217', 'Former software developer',
    'Software Engineer', 60000, FALSE,
    '2020-07-20', CURRENT_TIMESTAMP, 'inactive', 5, 1
),
(
    'Karan', 'Malhotra', 'karan.malhotra@example.com',
    '9876543218', 'Project management specialist',
    'Project Manager', 95000, TRUE,
    '2021-09-05', CURRENT_TIMESTAMP, 'active', 1, NULL
),
(
    'Pooja', 'Reddy', 'pooja.reddy@example.com',
    '9876543219', 'Former data analyst',
    'Data Analyst', 50000, FALSE,
    '2019-04-18', CURRENT_TIMESTAMP, 'terminated', 3, 9
);




ALTER TABLE employees
ADD COLUMN internal_note VARCHAR(100) DEFAULT 'N/A';

ALTER TABLE employees
RENAME COLUMN internal_note TO hr_note;

ALTER TABLE employees
DROP COLUMN hr_note;

SELECT * FROM employees;



