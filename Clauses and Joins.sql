select distinct salary
from employees;
select 
     age as employee_age,
     salary as employee_salary
from employees;
select*
From employees
where salary>50000
	and hire_date<'2016-01-01';
select*
from employees
where designation is null
or trim(designation)= '';
set sql_safe_updates=0;
update employees
set designation ='Data Scientist'
where designation is null
or trim(designation)= '';
select*
from employees
order by department_id asc,salary desc;
select*
from employees
where hire_date>='2018-01-018'
and hire_date<'2019-01-01'
order by hire_date asc
limit 5;
describe employees;
select sum(salary) as total_salary
from employees e
join departments d
on e.department_id=d.department_id
where department_name ='finance';
select min(age) as minimum_age
from employees;
describe location;
select l.location, max(e.salary) as maximum_salary
from employees e
join location l
on e.location_id = l.location_id
group by l.location;
select designation, avg(salary) as average_salary
from employees
where designation like '%Analyst%'
group by designation;
select department_id, count(*) as employee_count
from employees
group by department_id
having count(*) < 3;
select location_id,avg(age) as average_age
from employees
where gender = 'Female'
group by location_id
having avg(age) < 30;
select e.employee_name, e.designation, d.department_name
from employees e
inner join departments d
on e.department_id = d.department_id;
select d.department_name,
       count(e.employee_id) as employee_count
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name;
select i.location,e.employee_name
from employees e
right join location i
on e.location_id=i.location_id;
