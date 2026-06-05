-- practice set DISTINCT, GROUP BY, HAVING

-- Q1 Display unique genders.
select distinct(gender) from employee_demographics;

-- Q2 Find average age by gender.
select gender,avg(age) as avrage_age from employee_demographics
group by  gender;

-- Q3 Find total employees by gender.
select gender,count(employee_id) from employee_demographics
group by gender;

-- Q4 Show genders whose average age is greater than 40.
select gender,avg(age) from employee_demographics
group by gender
having avg(age)>40;

-- Q5 Find maximum age for each gender.
select gender,max(age) from employee_demographics
group by gender;

-- Q6 Display first 5 employees.
select * from employee_demographics
limit 5;

-- Q7 Display top 3 oldest employees.
select * from employee_demographics
 order by age desc
 limit 3;
 
-- Q8 Display top 3 highest-paid employees.
select * from employee_salary
order by salary desc
limit 3;

-- Q9 Display 2 youngest employees.
select * from employee_demographics
order by age
limit 2;

-- Q10 Display employee with highest salary.
select *
from employee_salary
order by salary desc
limit 1
;

