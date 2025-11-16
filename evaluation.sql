CREATE TABLE Employee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    salary INT,
    team_id INT NOT NULL,
    FOREIGN KEY (team_id) REFERENCES Team(id)
);


CREATE TABLE Team (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);


CREATE TABLE Leave (
    id INT AUTO_INCREMENT PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    employee_id INT NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES Employee(id)
);

--1/
SELECT id, first_name, last_name
FROM Employee
WHERE team_id IS NULL;


--2/
SELECT Employee.id, Employee.first_name, Employee.last_name
FROM Employee
LEFT JOIN Leave ON Employee.id = Leave.employee_id
WHERE Leave.id IS NULL;

--3/
SELECT 
    Leave.id,
    Leave.start_date,
    Leave.end_date,
    Employee.first_name,
    Employee.last_name,
    Team.name as team_name
FROM Leave
JOIN Employee ON Leave.employee_id = Employee.id
JOIN Team ON Employee.team_id = Team.id;


--4/
SELECT contract_type, COUNT(*) as nombre_employes
FROM Employee
GROUP BY contract_type;


--5/
SELECT COUNT(DISTINCT Employee.id) as nombre_en_conge
FROM Employee
JOIN Leave ON Employee.id = Leave.employee_id
WHERE CURDATE() BETWEEN Leave.start_date AND Leave.end_date;


--6/
SELECT 
    Employee.id,
    Employee.last_name,
    Employee.first_name,
    Team.name as team_name
FROM Employee
JOIN Team ON Employee.team_id = Team.id
JOIN Leave ON Employee.id = Leave.employee_id
WHERE CURDATE() BETWEEN Leave.start_date AND Leave.end_date;