CREATE SCHEMA sql_SickKids_test;
CREATE TABLE client(
Client_ID int,	
Client_Name	char(20),
Client_Type char(20)
);
INSERT INTO client
VALUES
(1000,'John Smith','Individual'),
(1001,'Andy Adam','Individual'),
(1002,'Jane Jones','Individual'),
(1003,'ACME Inc','Organization'),
(1004,'Julie Mann','Individual'),
(1005,'Stan Smith','Individual');

CREATE TABLE client_role(
Client_ID int,	
Client_Name	char(20),
Client_Role char(20)
);
INSERT INTO client_role
VALUES
(1000,'John Smith','Board Member'),
(1000,'John Smith','Staff'),
(1000,'John Smith','Campagin Chair'),
(1001,'Andy Adam','Prospect'),
(1001,'Andy Adam','Parent'),
(1002,'Jane Jones','Board Member');

CREATE TABLE revenue(
Client_ID int,	
Client_Name	char(20),
Gift_Type char(20),
Amount FLOAT,
Fiscal_Year int
);
INSERT INTO revenue
VALUES
(1000,'John Smith','Pledge',1500.00,2005),
(1000,'John Smith','Recurring Gift',20.00,2017),
(1000,'John Smith','One_time gift', 325.00, 2017),
(1002,'Jane Jones','One_time gift',100.00, 2015),
(1002,'Jane Jones','One_time gift',30.00, 2011);

CREATE TABLE marketing_segment(
Client_ID int NOT NULL,	
Segment_A_Date date NULL,
Segment_B_Date date NULL,
Segment_C_Date date NULL

);
INSERT INTO marketing_segment
VALUES
(1000, null , '2018-01-13', null),
(1001,'2017-05-21',null ,null ),
(1002,'2018-03-13', null, null),
(1003,null , null, '2017-12-25'),
(1004,null ,'2017-02-28',null);

