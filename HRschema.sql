-- =========================================
-- XOA BANG NEU DA TON TAI
-- =========================================
BEGIN EXECUTE IMMEDIATE 'DROP TABLE job_history'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE employees'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE departments'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE jobs'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE locations'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE countries'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE regions'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- =========================================
-- 1. REGIONS
-- =========================================
CREATE TABLE regions (
    region_id       NUMBER(5) PRIMARY KEY,
    region_name     VARCHAR2(25)
);

-- =========================================
-- 2. COUNTRIES
-- =========================================
CREATE TABLE countries (
    country_id      CHAR(2) PRIMARY KEY,
    country_name    VARCHAR2(40),
    region_id       NUMBER(5),
    CONSTRAINT fk_countries_region
        FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

-- =========================================
-- 3. LOCATIONS
-- =========================================
CREATE TABLE locations (
    location_id         NUMBER(4) PRIMARY KEY,
    street_address      VARCHAR2(40),
    postal_code         VARCHAR2(12),
    city                VARCHAR2(30) NOT NULL,
    state_province      VARCHAR2(25),
    country_id          CHAR(2),
    CONSTRAINT fk_locations_country
        FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

-- =========================================
-- 4. DEPARTMENTS
-- =========================================
CREATE TABLE departments (
    department_id       NUMBER(4) PRIMARY KEY,
    department_name     VARCHAR2(30) NOT NULL,
    manager_id          NUMBER(6),
    location_id         NUMBER(4),
    CONSTRAINT fk_departments_location
        FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- =========================================
-- 5. JOBS
-- =========================================
CREATE TABLE jobs (
    job_id          VARCHAR2(10) PRIMARY KEY,
    job_title       VARCHAR2(35) NOT NULL,
    min_salary      NUMBER(6),
    max_salary      NUMBER(6)
);

-- =========================================
-- 6. EMPLOYEES
-- =========================================
CREATE TABLE employees (
    employee_id         NUMBER(6) PRIMARY KEY,
    first_name          VARCHAR2(20),
    last_name           VARCHAR2(25) NOT NULL,
    email               VARCHAR2(25),
    phone_number        VARCHAR2(20),
    hire_date           DATE NOT NULL,
    job_id              VARCHAR2(10) NOT NULL,
    salary              NUMBER(8,2),
    commission_pct      NUMBER(2,2),
    manager_id          NUMBER(6),
    department_id       NUMBER(4),
    CONSTRAINT fk_employees_job
        FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Them khoa ngoai manager_id cho departments sau khi co employees
ALTER TABLE departments
ADD CONSTRAINT fk_departments_manager
FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

-- =========================================
-- 7. JOB_HISTORY
-- =========================================
CREATE TABLE job_history (
    employee_id         NUMBER(6),
    start_date          DATE,
    end_date            DATE,
    job_id              VARCHAR2(10),
    department_id       NUMBER(4),
    CONSTRAINT pk_job_history PRIMARY KEY (employee_id, start_date),
    CONSTRAINT fk_job_history_employee
        FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_job_history_job
        FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    CONSTRAINT fk_job_history_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
-- =========================================
-- REGIONS
-- =========================================
INSERT INTO regions VALUES (1, 'Europe');
INSERT INTO regions VALUES (2, 'Americas');
INSERT INTO regions VALUES (3, 'Asia');
INSERT INTO regions VALUES (4, 'Middle East and Africa');

-- =========================================
-- COUNTRIES
-- =========================================
INSERT INTO countries VALUES ('US', 'United States', 2);
INSERT INTO countries VALUES ('CA', 'Canada', 2);
INSERT INTO countries VALUES ('UK', 'United Kingdom', 1);
INSERT INTO countries VALUES ('JP', 'Japan', 3);

-- =========================================
-- LOCATIONS
-- =========================================
INSERT INTO locations VALUES (1400, '2014 Jabberwocky Rd', '26192', 'Southlake', 'Texas', 'US');
INSERT INTO locations VALUES (1500, '2011 Interiors Blvd', '99236', 'South San Francisco', 'California', 'US');
INSERT INTO locations VALUES (1700, '2004 Charade Rd', '98199', 'Seattle', 'Washington', 'US');
INSERT INTO locations VALUES (1800, '147 Spadina Ave', 'M5V2L7', 'Toronto', 'Ontario', 'CA');
INSERT INTO locations VALUES (1900, '6092 Boxwood St', 'YSW9T2', 'London', NULL, 'UK');

-- =========================================
-- JOBS
-- =========================================
INSERT INTO jobs VALUES ('AD_PRES',   'President',              20000, 40000);
INSERT INTO jobs VALUES ('AD_VP',     'Administration Vice President', 15000, 30000);
INSERT INTO jobs VALUES ('IT_PROG',   'Programmer',              4000, 10000);
INSERT INTO jobs VALUES ('SA_REP',    'Sales Representative',    6000, 12000);
INSERT INTO jobs VALUES ('ST_CLERK',  'Stock Clerk',             2000,  5000);
INSERT INTO jobs VALUES ('ST_MAN',    'Stock Manager',           5000,  9000);
INSERT INTO jobs VALUES ('FI_ACCOUNT','Accountant',              4000,  9000);

-- =========================================
-- DEPARTMENTS
-- manager_id tam thoi de NULL truoc
-- =========================================
INSERT INTO departments VALUES (10, 'Administration', NULL, 1700);
INSERT INTO departments VALUES (20, 'Marketing',      NULL, 1800);
INSERT INTO departments VALUES (50, 'Shipping',       NULL, 1500);
INSERT INTO departments VALUES (60, 'IT',             NULL, 1400);
INSERT INTO departments VALUES (80, 'Sales',          NULL, 1800);
INSERT INTO departments VALUES (90, 'Executive',      NULL, 1700);
INSERT INTO departments VALUES (110, 'Accounting',    NULL, 1900);
INSERT INTO departments VALUES (500, 'Temporary',     NULL, 1700);

-- =========================================
-- EMPLOYEES
-- =========================================
INSERT INTO employees VALUES (100, 'Steven',   'King',     'SKING',    '111', DATE '1994-06-17', 'AD_PRES',    24000, NULL,  NULL, 90);
INSERT INTO employees VALUES (101, 'Neena',    'Kochhar',  'NKOCHHAR', '112', DATE '1995-09-21', 'AD_VP',      17000, NULL,  100, 90);
INSERT INTO employees VALUES (102, 'Lex',      'De Haan',  'LDEHAAN',  '113', DATE '1993-01-13', 'AD_VP',      17000, NULL,  100, 90);
INSERT INTO employees VALUES (103, 'Alexander','Hunold',   'AHUNOLD',  '114', DATE '1998-01-03', 'IT_PROG',     9000, NULL,  102, 60);
INSERT INTO employees VALUES (104, 'Bruce',    'Ernst',    'BERNST',   '115', DATE '1998-05-21', 'IT_PROG',     6000, NULL,  103, 60);
INSERT INTO employees VALUES (105, 'David',    'Austin',   'DAUSTIN',  '116', DATE '1997-06-25', 'IT_PROG',     4800, NULL,  103, 60);
INSERT INTO employees VALUES (106, 'Valli',    'Pataballa','VPATABAL', '117', DATE '1998-02-05', 'IT_PROG',     4800, NULL,  103, 60);
INSERT INTO employees VALUES (107, 'Diana',    'Lorentz',  'DLORENTZ', '118', DATE '1999-02-07', 'IT_PROG',     4200, NULL,  103, 60);

INSERT INTO employees VALUES (120, 'Matthew',  'Weiss',    'MWEISS',   '119', DATE '1996-07-18', 'ST_MAN',      8000, NULL,  101, 50);
INSERT INTO employees VALUES (121, 'Adam',     'Fripp',    'AFRIPP',   '120', DATE '1997-04-10', 'ST_MAN',      8200, NULL,  101, 50);
INSERT INTO employees VALUES (122, 'Payam',    'Kaufling', 'PKAUFLIN', '121', DATE '1995-05-01', 'ST_MAN',      7900, NULL,  101, 50);
INSERT INTO employees VALUES (123, 'Shanta',   'Vollman',  'SVOLLMAN', '122', DATE '1997-10-10', 'ST_MAN',      6500, NULL,  101, 50);
INSERT INTO employees VALUES (124, 'Kevin',    'Mourgos',  'KMOURGOS', '123', DATE '1999-11-16', 'ST_MAN',      5800, NULL,  100, 50);

INSERT INTO employees VALUES (125, 'Julia',    'Nayer',    'JNAYER',   '124', DATE '1997-07-16', 'ST_CLERK',    3200, NULL,  124, 50);
INSERT INTO employees VALUES (126, 'Irene',    'Mikkilineni','IMIKKILI','125', DATE '1998-09-28', 'ST_CLERK',    2700, NULL, 124, 50);
INSERT INTO employees VALUES (127, 'James',    'Landry',   'JLANDRY',  '126', DATE '1999-01-14', 'ST_CLERK',    2400, NULL, 124, 50);
INSERT INTO employees VALUES (128, 'Steven',   'Markle',   'SMARKLE',  '127', DATE '2000-03-08', 'ST_CLERK',     800, NULL, 124, 50);

INSERT INTO employees VALUES (145, 'John',     'Russell',  'JRUSSEL',  '128', DATE '1996-10-01', 'SA_REP',     14000, 0.40, 100, 80);
INSERT INTO employees VALUES (146, 'Karen',    'Partners', 'KPARTNER', '129', DATE '1997-01-05', 'SA_REP',     13500, 0.30, 100, 80);
INSERT INTO employees VALUES (147, 'Alberto',  'Errazuriz','AERRAZUR', '130', DATE '1997-03-10', 'SA_REP',     12000, 0.30, 145, 80);
INSERT INTO employees VALUES (148, 'Gerald',   'Cambrault','GCAMBRAU', '131', DATE '1998-10-15', 'SA_REP',     11000, 0.25, 145, 80);
INSERT INTO employees VALUES (149, 'Eleni',    'Zlotkey',  'EZLOTKEY', '132', DATE '2000-01-29', 'SA_REP',     10500, 0.20, 145, 80);

INSERT INTO employees VALUES (176, 'Jonathon', 'Taylor',   'JTAYLOR',  '133', DATE '1998-03-24', 'SA_REP',      8600, 0.20, 149, 80);
INSERT INTO employees VALUES (177, 'Jack',     'Livingston','JLIVINGS', '134', DATE '1998-04-23', 'SA_REP',      8400, 0.20, 149, 80);
INSERT INTO employees VALUES (178, 'Kimberely','Grant',    'KGRANT',   '135', DATE '1999-05-24', 'SA_REP',      7000, 0.15, 149, 80);

INSERT INTO employees VALUES (200, 'Jennifer', 'Whalen',   'JWHALEN',  '136', DATE '1994-09-17', 'FI_ACCOUNT',   4400, NULL, 101, 110);
INSERT INTO employees VALUES (201, 'Michael',  'Hartstein','MHARTSTE', '137', DATE '1995-02-17', 'FI_ACCOUNT',   3300, NULL, 200, 20);
INSERT INTO employees VALUES (202, 'Pat',      'Fay',      'PFAY',     '138', DATE '1996-08-17', 'FI_ACCOUNT',   6000, NULL, 200, 20);
INSERT INTO employees VALUES (203, 'Susan',    'Mavris',   'SMAVRIS',  '139', DATE '1997-06-07', 'FI_ACCOUNT',   6500, NULL, 101, 10);
INSERT INTO employees VALUES (204, 'Hermann',  'Baer',     'HBAER',    '140', DATE '1994-06-07', 'FI_ACCOUNT',  10000, NULL, 101, 10);
INSERT INTO employees VALUES (205, 'Shelley',  'Higgins',  'SHIGGINS', '141', DATE '1994-06-07', 'FI_ACCOUNT',  12000, NULL, 101, 110);
INSERT INTO employees VALUES (206, 'William',  'Gietz',    'WGIETZ',   '142', DATE '1995-06-07', 'FI_ACCOUNT',   8300, NULL, 205, 110);
INSERT INTO employees VALUES (207, 'Kevin',    'Davies',   'KDAVIES',  '143', DATE '1998-03-20', 'FI_ACCOUNT',   3100, NULL, 205, 110);

-- Cập nhật manager cho departments
UPDATE departments SET manager_id = 203 WHERE department_id = 10;
UPDATE departments SET manager_id = 201 WHERE department_id = 20;
UPDATE departments SET manager_id = 124 WHERE department_id = 50;
UPDATE departments SET manager_id = 103 WHERE department_id = 60;
UPDATE departments SET manager_id = 145 WHERE department_id = 80;
UPDATE departments SET manager_id = 100 WHERE department_id = 90;
UPDATE departments SET manager_id = 205 WHERE department_id = 110;

-- =========================================
-- JOB_HISTORY
-- =========================================
INSERT INTO job_history VALUES (102, DATE '1991-01-13', DATE '1992-12-31', 'IT_PROG', 60);
INSERT INTO job_history VALUES (145, DATE '1994-10-01', DATE '1996-09-30', 'SA_REP', 80);
INSERT INTO job_history VALUES (200, DATE '1992-09-17', DATE '1994-09-16', 'FI_ACCOUNT', 110);
INSERT INTO job_history VALUES (201, DATE '1993-02-17', DATE '1995-02-16', 'ST_CLERK', 50);
INSERT INTO job_history VALUES (203, DATE '1995-06-07', DATE '1997-06-06', 'AD_VP', 90);

COMMIT;

-- =====================================================
-- NHOM 1: SELECT VA WHERE
-- =====================================================

-- Cau 1
SELECT last_name, salary
FROM employees
WHERE salary > 12000;

-- Cau 2
SELECT last_name, salary
FROM employees
WHERE salary < 5000 OR salary > 12000;

-- Cau 3
SELECT last_name, job_id, hire_date
FROM employees
WHERE hire_date BETWEEN TO_DATE('20/02/1998', 'DD/MM/YYYY')
                    AND TO_DATE('01/05/1998', 'DD/MM/YYYY')
ORDER BY hire_date ASC;

-- Cau 4
SELECT last_name, department_id
FROM employees
WHERE department_id IN (20, 50)
ORDER BY last_name ASC;

-- Cau 5
SELECT last_name, hire_date
FROM employees
WHERE TO_CHAR(hire_date, 'YYYY') = '1994';

-- Cau 6
SELECT last_name, job_id
FROM employees
WHERE manager_id IS NULL;

-- Cau 7
SELECT last_name, salary, commission_pct
FROM employees
WHERE commission_pct IS NOT NULL
ORDER BY salary DESC, commission_pct DESC;

-- Cau 8
SELECT last_name
FROM employees
WHERE last_name LIKE '__a%';

-- Cau 9
SELECT last_name
FROM employees
WHERE LOWER(last_name) LIKE '%a%'
  AND LOWER(last_name) LIKE '%e%';

-- Cau 10
SELECT last_name, job_id, salary
FROM employees
WHERE job_id IN ('SA_REP', 'ST_CLERK')
  AND salary NOT IN (2500, 3500, 7000);

-- =====================================================
-- NHOM 2: CAC HAM XU LY DU LIEU
-- =====================================================

-- Cau 11
SELECT employee_id,
       last_name,
       ROUND(salary * 1.15, 0) AS "New Salary"
FROM employees;

-- Cau 12
SELECT INITCAP(last_name) AS "Ten Nhan Vien",
       LENGTH(last_name) AS "Chieu Dai"
FROM employees
WHERE UPPER(SUBSTR(last_name, 1, 1)) IN ('J', 'A', 'L', 'M')
ORDER BY last_name ASC;

-- Cau 13
SELECT last_name,
       TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date)) AS "So Thang Lam Viec"
FROM employees
ORDER BY MONTHS_BETWEEN(SYSDATE, hire_date) ASC;

-- Cau 14
SELECT last_name || ' earns ' ||
       TO_CHAR(salary, '$99,999') ||
       ' monthly but wants ' ||
       TO_CHAR(salary * 3, '$99,999') AS "Dream Salaries"
FROM employees;

-- Cau 15
SELECT last_name,
       CASE
           WHEN commission_pct IS NULL THEN 'No commission'
           ELSE TO_CHAR(commission_pct)
       END AS "Commission"
FROM employees;

-- Cau 16
SELECT job_id,
       DECODE(job_id,
              'AD_PRES', 'A',
              'ST_MAN', 'B',
              'IT_PROG', 'C',
              'SA_REP', 'D',
              'ST_CLERK', 'E',
              '0') AS "GRADE"
FROM employees;

-- =====================================================
-- NHOM 3: JOIN
-- =====================================================

-- Cau 17
SELECT e.last_name, e.department_id, d.department_name
FROM employees e, departments d, locations l
WHERE e.department_id = d.department_id
  AND d.location_id = l.location_id
  AND UPPER(l.city) = 'TORONTO';

-- Cau 18
SELECT e.employee_id AS "Ma NV",
       e.last_name   AS "Ten NV",
       m.employee_id AS "Ma Quan Ly",
       m.last_name   AS "Ten Quan Ly"
FROM employees e, employees m
WHERE e.manager_id = m.employee_id;

-- Cau 19
SELECT e1.last_name AS "Nhan Vien 1",
       e2.last_name AS "Nhan Vien 2",
       e1.department_id AS "Phong Ban"
FROM employees e1, employees e2
WHERE e1.department_id = e2.department_id
  AND e1.employee_id < e2.employee_id
ORDER BY e1.department_id, e1.last_name;

-- Cau 20
SELECT last_name, hire_date
FROM employees
WHERE hire_date > (
    SELECT hire_date
    FROM employees
    WHERE last_name = 'Davies'
);

-- Cau 21
SELECT e.last_name AS "Nhan Vien",
       e.hire_date AS "Ngay Vao",
       m.last_name AS "Quan Ly",
       m.hire_date AS "Quan Ly Vao"
FROM employees e, employees m
WHERE e.manager_id = m.employee_id
  AND e.hire_date < m.hire_date;

-- =====================================================
-- NHOM 4: GROUP BY, HAVING
-- =====================================================

-- Cau 22
SELECT job_id,
       MIN(salary) AS "Luong Thap Nhat",
       MAX(salary) AS "Luong Cao Nhat",
       ROUND(AVG(salary), 2) AS "Luong Trung Binh",
       SUM(salary) AS "Tong Luong"
FROM employees
GROUP BY job_id
ORDER BY job_id;

-- Cau 23
SELECT d.department_id,
       d.department_name,
       COUNT(e.employee_id) AS "So Nhan Vien"
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;

-- =====================================================
-- NHOM 5: SUBQUERY
-- =====================================================

-- Cau 25
SELECT last_name, hire_date
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE last_name = 'Zlotkey'
)
AND last_name <> 'Zlotkey';

-- Cau 26
SELECT last_name, department_id, job_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location_id = 1700
);

-- Cau 27
SELECT last_name, manager_id
FROM employees
WHERE manager_id IN (
    SELECT employee_id
    FROM employees
    WHERE last_name = 'King'
);

-- Cau 28
SELECT last_name, salary, department_id
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
AND department_id IN (
    SELECT department_id
    FROM employees
    WHERE last_name LIKE '%n'
);

-- Cau 29
SELECT department_id, department_name
FROM departments d
WHERE (
    SELECT COUNT(*)
    FROM employees e
    WHERE e.department_id = d.department_id
) < 3
ORDER BY department_id;

-- Cau 30
SELECT department_id, COUNT(*) AS "So Nhan Vien", 'Dong nhat' AS "Loai"
FROM employees
GROUP BY department_id
HAVING COUNT(*) = (
    SELECT MAX(COUNT(*))
    FROM employees
    GROUP BY department_id
)
UNION ALL
SELECT department_id, COUNT(*) AS "So Nhan Vien", 'It nhat' AS "Loai"
FROM employees
GROUP BY department_id
HAVING COUNT(*) = (
    SELECT MIN(COUNT(*))
    FROM employees
    GROUP BY department_id
);

-- Cau 31
SELECT last_name, hire_date, TO_CHAR(hire_date, 'Day') AS "Thu trong tuan"
FROM employees
WHERE TO_CHAR(hire_date, 'Day') = (
    SELECT TO_CHAR(hire_date, 'Day')
    FROM employees
    GROUP BY TO_CHAR(hire_date, 'Day')
    HAVING COUNT(*) = (
        SELECT MAX(COUNT(*))
        FROM employees
        GROUP BY TO_CHAR(hire_date, 'Day')
    )
);

-- Cau 32
SELECT last_name, salary
FROM (
    SELECT last_name, salary
    FROM employees
    ORDER BY salary DESC
)
WHERE ROWNUM <= 3;

-- Cau 33
SELECT e.last_name, e.department_id
FROM employees e, departments d, locations l
WHERE e.department_id = d.department_id
  AND d.location_id = l.location_id
  AND UPPER(l.state_province) = 'CALIFORNIA';

-- =====================================================
-- NHOM 6: DML
-- =====================================================

-- Cau 34
SELECT employee_id, last_name
FROM employees
WHERE employee_id = 3;

UPDATE employees
SET last_name = 'Drexler'
WHERE employee_id = 3;

COMMIT;

SELECT employee_id, last_name
FROM employees
WHERE employee_id = 3;

-- Cau 35
SELECT e1.last_name, e1.salary, e1.department_id
FROM employees e1
WHERE e1.salary < (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e1.department_id
)
ORDER BY e1.department_id;

-- Cau 36
SELECT employee_id, last_name, salary
FROM employees
WHERE salary < 900;

UPDATE employees
SET salary = salary + 100
WHERE salary < 900;

COMMIT;

-- Cau 37
SELECT COUNT(*)
FROM employees
WHERE department_id = 500;

DELETE FROM departments
WHERE department_id = 500;

COMMIT;

-- Truong hop co nhan vien trong phong 500
UPDATE employees
SET department_id = NULL
WHERE department_id = 500;

DELETE FROM departments
WHERE department_id = 500;

COMMIT;

-- Cau 38
SELECT department_id, department_name
FROM departments
WHERE department_id NOT IN (
    SELECT DISTINCT department_id
    FROM employees
    WHERE department_id IS NOT NULL
);

DELETE FROM departments
WHERE department_id NOT IN (
    SELECT DISTINCT department_id
    FROM employees
    WHERE department_id IS NOT NULL
);

COMMIT;