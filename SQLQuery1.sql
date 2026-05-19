CREATE DATABASE COMPANY

use COMPANY

create table Employee(
SSN int PRIMARY KEY,
First_Name varchar(50) NOT NULL,
Last_Name varchar(50) NOT NULL,
Gender varchar(10) NOT NULL,
Birth_Date date NOT NULL,
Department_Number varchar(50) NOT NULL
)
ALTER TABLE Employee
Drop COLUMN Department_Number;

ALTER TABLE Employee
ADD Department_Number int NOT NULL

ALTER TABLE Employee
ADD Department_ID int,
Superviser_ID int NOT NULL,
FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID),
FOREIGN KEY (Superviser_ID) REFERENCES Employee(SSN);



CREATE TABLE Department(
Department_ID int PRIMARY KEY NOT NULL,
Department_Name varchar(50) NOT NULL,
Hire_Date date NOT NULL,
SSN int NOT NULL,
CONSTRAINT Manager_ID FOREIGN KEY (SSN) REFERENCES Employee(SSN)
);

CREATE TABLE Department_Locations(
Department_ID int,
Locations varchar(50) NOT NULL,
CONSTRAINT Department_ID FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Project(
Project_Number int PRIMARY KEY,
Project_Name varchar(50) NOT NULL,
Location varchar(50),
Department_ID int
CONSTRAINT Department_Number FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

CREATE TABLE Work_ON_Project(
Project_Number int NOT NULL,
SSN int NOT NULL,
PRIMARY KEY (Project_Number,SSN),
FOREIGN KEY (SSN) REFERENCES Employee(SSN),
FOREIGN KEY (Project_Number) REFERENCES Project(Project_Number)
);
ALTER TABLE Work_ON_Project
ADD Work_Hour int NOT NULL

CREATE TABLE Dependent(
Dependent_Name varchar(50) NOT NULL,
SSN int NOT NULL,
Gender varchar(10) NOT NULL,
Birth_Date date NOT NULL,
PRIMARY KEY (Dependent_Name,SSN),
FOREIGN KEY (SSN) REFERENCES Employee(SSN)
);