USE practicedrill_db;
select * from employees;
select
first_name,
upper(first_name) as name_upper,
lower(last_name) as name_lower
from employees;
select
concat(first_name, ' ', last_name) as full_name,
department
from employees;

select
department,
substring(department, 1, 3) as dept_code
from employees;

select
first_name,
length(first_name) as name_length
from employees;

SELECT 
    first_name,
    hire_date,
    YEAR(hire_date) AS hire_year,
    MONTH(hire_date) AS hire_month,
    DAY(hire_date) AS hire_day
FROM employees;

SELECT 
    first_name,
    hire_date,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_worked
FROM employees;

SELECT 
    first_name,
    DATE_FORMAT(hire_date, '%M %d, %Y') AS formatted_date
FROM employees;

select
first_name,
salary,
if (salary > 70000, 'higher earner', 'regular') as category
from employees;

SELECT 
    first_name,
    department,
    salary,
    CASE 
        WHEN salary >= 90000 THEN 'Executive Level'
        WHEN salary BETWEEN 60000 AND 89999 THEN 'Mid Level'
        ELSE 'Entry Level'
    END AS salary_band
FROM employees;

SELECT 
    first_name,
    COALESCE(department, 'Unassigned') AS dept_status
FROM employees;
SELECT 
    first_name,
    COALESCE(department, 'Unassigned') AS dept_status
FROM employees;

select 
first_name,
department
from employees
where department like '%F';

SELECT 
    first_name,
    department,
    salary
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);

SELECT 
    first_name,
    salary
FROM employees
ORDER BY salary DESC
LIMIT 3;
