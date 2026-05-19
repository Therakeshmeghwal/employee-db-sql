-- question 1
-- find out the working location of each employee
select emp_name, location from employee;

-- question 2
-- create salary column and update salary department wise
set sql_safe_updates = 0;
update employee set salary = 
case 
    when dept_id = 'd1' then 40000 
    when dept_id = 'd2' then 30000 
    when dept_id = 'd3' then 55000
    when dept_id = 'd4' then 60000
    when dept_id = 'd5' then 75000
    when dept_id = 'd6' then 100000
    when dept_id = 'd7' then 125000
    when dept_id = 'd8' then 130000
    when dept_id = 'd9' then 150000
end;

select * from employee;

-- question 3
-- find which project each employee is working on
select e.emp_name, p.project_name 
from employee e 
join workhours w on e.emp_id = w.emp_id 
join project p on w.project_id = p.project_id;

-- question 4
-- find total hours worked on each project by each employee
select e.emp_name, p.project_name, sum(w.hours_worked) as total_hours 
from employee e 
join workhours w on e.emp_id = w.emp_id
join project p on w.project_id = p.project_id 
group by e.emp_name, p.project_name;

-- question 5
-- find employees who are not working on any project
select emp_name from employee 
where emp_id not in (select emp_id from workhours);

-- question 6
-- find the project with maximum hours worked
select p.project_name, w.hours_worked 
from workhours w 
join project p on w.project_id = p.project_id
where w.hours_worked = (select max(hours_worked) from workhours);

-- question 9
-- find employees who worked more than 20 hours on a project
select e.emp_name, p.project_name, w.hours_worked 
from employee e 
join workhours w on e.emp_id = w.emp_id 
join project p on w.project_id = p.project_id 
where w.hours_worked > 20;

-- question 10
-- classify employees based on job title
select emp_name, job_title,
case
    when job_title = 'manager' then 'manager'
    when job_title = 'developer' then 'developer'
    else 'other'
end as category
from employee;

-- question 11
-- find employees working on multiple projects
select e.emp_name, count(w.project_id) as total_projects 
from employee e 
join workhours w on e.emp_id = w.emp_id
group by e.emp_name 
having count(w.project_id) > 1;

-- question 12
-- rank employees based on total hours worked
select e.emp_name, sum(w.hours_worked) as total_hours, 
rank() over(order by sum(w.hours_worked) desc) as ranking
from employee e 
join workhours w on e.emp_id = w.emp_id 
group by e.emp_name;

-- question 13
-- find employees whose total working hours are above average
select e.emp_name 
from employee e 
join workhours w on e.emp_id = w.emp_id 
group by e.emp_name 
having sum(w.hours_worked) > (
    select avg(total_hours) 
    from (select sum(hours_worked) as total_hours from workhours group by emp_id) as avg_table
);

-- question 14
-- update engineering employees as senior developer
update employee set job_title = 'senior developer' 
where dept_id = 'd3' and job_title not in ('manager','hr specialist');

select * from employee;

-- question 15
-- find department with highest average salary
select d.dept_name, avg(e.salary) as avg_salary 
from employee e 
join department d on e.dept_id = d.dept_id 
group by d.dept_name
order by avg_salary desc 
limit 1;
