-- question 7
-- create a view for department wise employee salary
create view dept_salary_view as 
select d.dept_name, e.emp_name, e.salary 
from employee e join department d on e.dept_id = d.dept_id;

select * from dept_salary_view;

-- question 8
-- create a view for employee project details
create view employee_project_view as 
select e.emp_name, p.project_name 
from employee e join workhours w on e.emp_id = w.emp_id 
join project p on w.project_id = p.project_id;

select * from employee_project_view;
