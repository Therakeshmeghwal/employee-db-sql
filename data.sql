-- insert values into department table
insert into department values
('d1','hr'),
('d2','sales'),
('d3','engineering'),
('d4','finance'),
('d5','marketing'),
('d6','it'),
('d7','operations'),
('d8','support'),
('d9','management');

-- insert values into employee table
insert into employee values
(101,'amit sharma','developer','d3','mumbai',0),
(102,'riya singh','manager','d1','delhi',0),
(103,'rahul verma','analyst','d4','pune',0),
(104,'sneha patil','hr specialist','d1','mumbai',0),
(105,'karan mehta','developer','d6','bangalore',0),
(106,'priya nair','tester','d6','chennai',0),
(107,'arjun rao','sales executive','d2','hyderabad',0),
(108,'neha joshi','marketing lead','d5','pune',0),
(109,'vikas jain','operations manager','d7','delhi',0),
(110,'anjali shah','support engineer','d8','mumbai',0);

-- insert values into project table
insert into project values
('p1','banking app'),
('p2','hr portal'),
('p3','e-commerce website'),
('p4','crm system'),
('p5','payroll system');

-- insert values into workhours table
insert into workhours values
(101,'p1',25),
(101,'p2',10),
(103,'p1',15),
(105,'p3',35),
(106,'p3',20),
(107,'p4',18),
(108,'p5',22),
(109,'p4',30),
(110,'p2',12);
