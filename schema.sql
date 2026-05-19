-- create database
create database employee_db;

-- use database
use employee_db;

-- create department table
create table department (
    dept_id varchar(5) primary key,
    dept_name varchar(50)
);

-- create employee table
create table employee (
    emp_id int primary key,
    emp_name varchar(50),
    job_title varchar(50),
    dept_id varchar(5),
    location varchar(50),
    salary int,
    foreign key (dept_id) references department(dept_id)
);

-- create project table
create table project (
    project_id varchar(5) primary key,
    project_name varchar(50)
);

-- create workhours table
create table workhours (
    emp_id int,
    project_id varchar(5),
    hours_worked int,
    foreign key (emp_id) references employee(emp_id),
    foreign key (project_id) references project(project_id)
);
