-- CREATING SCHEMAS FOR USAGE 
CREATE SCHEMA AICOMPANY_DB2;
USE AICOMPANY_DB2;






-- #####################################################################################################################################################

DROP TABLE IF EXISTS CLIENTS;
CREATE TABLE CLIENTS
	(
    CLIENT_ID						VARCHAR(10) NOT NULL UNIQUE,
    CLIENT_NAME						VARCHAR(100) NOT NULL UNIQUE,
    INDUSTRY						ENUM('BANKING', 'INVESTMENT MANAGEMENT', 'INSURANCE', 'CRYPTOCURRENCY', 'LENDING', 'FINANCE' ) NOT NULL,
    EMAIL							VARCHAR(100) NOT NULL,
    PHONE							VARCHAR(15) NOT NULL,
	CONSTRAINT CLIENT_ID PRIMARY KEY (CLIENT_ID)
);


INSERT INTO CLIENTS (CLIENT_ID, CLIENT_NAME, INDUSTRY, EMAIL, PHONE)VALUES 
('C001', 'Alpha Banking', 'BANKING', 'alpha@banking.com', 1234567890),
('C002', 'Beta Investments', 'INVESTMENT MANAGEMENT', 'beta@investments.com', 9876543210),
('C003', 'Gamma Insurance', 'INSURANCE', 'gamma@insurance.com', 1122334455),
('C004', 'Delta Crypto', 'CRYPTOCURRENCY', 'delta@crypto.com', 3344556677),
('C005', 'Epsilon Lending', 'LENDING', 'epsilon@lending.com', 9988776655),
('C006', 'Zeta Finance', 'FINANCE', 'zeta@finance.com', 5566778899),
('C007', 'Eta Assurance', 'INSURANCE', 'eta@assurance.com', 4433221100),
('C008', 'Theta Ventures', 'INVESTMENT MANAGEMENT', 'theta@ventures.com', 5678901234),
('C009', 'Iota Lending', 'LENDING', 'iota@lending.com', 7890123456),
('C010', 'Kappa Funds', 'BANKING', 'kappa@funds.com', 6789012345);


-- #####################################################################################################################################################

DROP TABLE IF EXISTS OPERATIONS;
CREATE TABLE OPERATIONS
	(
    OPERATIONS_ID					VARCHAR(10) NOT NULL,
    PROCESS_NAME					VARCHAR(50) NOT NULL UNIQUE,
    AI_AUTOMATION_LEVEL				DECIMAL (10,2) NOT NULL CHECK (AI_AUTOMATION_LEVEL <= 100),
    OPSTATUS						ENUM('PENDING', 'COMPLETED', 'DROPPED') NOT NULL, 
    OPTYPE							ENUM('DATA PROCESSING', 'MODEL', 'TRAINING', 'DEPLOYMENT', 'MAINTENANCE') NOT NULL,
	CONSTRAINT OPERATIONSID PRIMARY KEY (OPERATIONS_ID)
);

INSERT INTO OPERATIONS (OPERATIONS_ID, PROCESS_NAME, AI_AUTOMATION_LEVEL, OPSTATUS, OPTYPE)VALUES 
('O001', 'Data Cleaning', 80.50, 'COMPLETED', 'DATA PROCESSING'),
('O002', 'Model Training', 95.00, 'PENDING', 'TRAINING'),
('O003', 'Model Deployment', 70.00, 'PENDING', 'DEPLOYMENT'),
('O004', 'Feature Engineering', 85.00, 'COMPLETED', 'DATA PROCESSING'),
('O005', 'Model Validation', 90.00, 'COMPLETED', 'TRAINING'),
('O006', 'Deployment Monitoring', 60.00, 'PENDING', 'MAINTENANCE'),
('O007', 'Data Analysis', 88.00, 'COMPLETED', 'DATA PROCESSING'),
('O008', 'Model Optimization', 92.00, 'PENDING', 'TRAINING'),
('O009', 'System Updates', 75.00, 'PENDING', 'MAINTENANCE'),
('O010', 'Pipeline Automation', 98.00, 'COMPLETED', 'DEPLOYMENT');

-- #####################################################################################################################################################

DROP TABLE IF EXISTS EMPLOYEE;

CREATE TABLE EMPLOYEE
(
    Employee_ID            VARCHAR(10) PRIMARY KEY,
    Operations_ID          VARCHAR(10), 
    MKTGID                 VARCHAR(10) UNIQUE, -- Added UNIQUE constraint
    DEVID                  VARCHAR(10) UNIQUE, -- Added UNIQUE constraint
    ACNTMGRID              VARCHAR(10) UNIQUE, -- Added UNIQUE constraint
    SUPERVISORID           VARCHAR(10),
    EmpName                VARCHAR(50) NOT NULL,
    EmpRole                ENUM('AI ENGINEER', 'CYBERSECURITY ANALYST', 'DATA SCIENTIST', 'CRYPTOCURRENCY ANALYST', 
                                'AI RESEARCH SCIENTIST', 'AI PRODUCT MANAGER', 'MACHINE LEARNING ENGINEER', 
                                'MARKETING STRATEGIST', 'DEVELOPER', 'ACCOUNT MANAGER') NOT NULL,
    Hire_Date              DATE,
    Total_Compensation     DECIMAL(15, 2) NOT NULL CHECK (Total_Compensation > 0),
    CONSTRAINT EMP_FK FOREIGN KEY (Operations_ID) REFERENCES OPERATIONS(Operations_ID),
    CONSTRAINT EMP_FK2 FOREIGN KEY (SUPERVISORID) REFERENCES EMPLOYEE(Employee_ID)
);

-- Trigger for Hire_Date validation
DELIMITER //
CREATE TRIGGER hire_date_check 
BEFORE INSERT ON EMPLOYEE
FOR EACH ROW
BEGIN
    IF NEW.Hire_Date > CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hire_Date cannot be in the future';
    END IF;
END;
//
DELIMITER ;

DELIMITER //
CREATE TRIGGER hire_date_check2 
BEFORE UPDATE ON EMPLOYEE
FOR EACH ROW
BEGIN
    IF NEW.Hire_Date > CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hire_Date cannot be in the future';
    END IF;
END;
//
DELIMITER ;

INSERT INTO EMPLOYEE (Employee_ID, Operations_ID, MKTGID, DEVID, ACNTMGRID, SUPERVISORID, EmpName, EmpRole, Hire_Date, Total_Compensation)
VALUES 
('E001', 'O001', NULL, 'D001', NULL, NULL, 'Alice Johnson', 'DEVELOPER', '2022-01-15', 85000.00),
('E002', 'O002', 'M001', NULL, NULL, 'E001', 'Bob Smith', 'MARKETING STRATEGIST', '2021-05-20', 75000.00),
('E003', 'O003', NULL, NULL, 'A001', 'E001', 'Charlie Brown', 'ACCOUNT MANAGER', '2023-03-10', 70000.00),
('E004', 'O004', NULL, 'D002', NULL, 'E001', 'David Lee', 'DEVELOPER', '2021-12-01', 82000.00),
('E005', 'O005', 'M002', NULL, NULL, 'E002', 'Emily Davis', 'MARKETING STRATEGIST', '2022-06-15', 76000.00),
('E006', 'O006', NULL, 'D003', NULL, 'E001', 'Frank Miller', 'DEVELOPER', '2023-02-10', 81000.00),
('E007', 'O007', NULL, NULL, 'A002', 'E003', 'Grace Hall', 'ACCOUNT MANAGER', '2021-08-05', 72000.00),
('E008', 'O008', 'M003', NULL, NULL, 'E002', 'Hannah Wilson', 'MARKETING STRATEGIST', '2023-05-01', 74000.00),
('E009', 'O009', NULL, 'D004', NULL, 'E001', 'Ian Brown', 'DEVELOPER', '2021-11-20', 83000.00),
('E010', 'O010', NULL, NULL, 'A003', 'E003', 'Jessica Green', 'ACCOUNT MANAGER', '2022-04-25', 71000.00);


-- Create MARKETING_STRATEGIST table
CREATE TABLE MARKETING_STRATEGIST
(
    MKTGID VARCHAR(10) PRIMARY KEY,
    CONSTRAINT MKTG_FK FOREIGN KEY (MKTGID) REFERENCES EMPLOYEE(MKTGID)
);


INSERT INTO MARKETING_STRATEGIST (MKTGID) VALUES 
('M001'), 
('M002'), 
('M003');


-- Create ACCOUNT_MGR table
CREATE TABLE ACCOUNT_MGR
(
    ACNTMGRID VARCHAR(10) PRIMARY KEY,
    ACLIENT_ID VARCHAR(10),
    CONSTRAINT ACNTMGR_FK FOREIGN KEY (ACNTMGRID) REFERENCES EMPLOYEE(ACNTMGRID),
    CONSTRAINT ACLIENT_FK FOREIGN KEY (ACLIENT_ID) REFERENCES CLIENTS(Client_ID)
);

INSERT INTO ACCOUNT_MGR (ACNTMGRID, ACLIENT_ID)VALUES 
('A001', 'C001'),
('A002', 'C002'),
('A003', 'C003');



-- #####################################################################################################################################################


CREATE TABLE Marketing_Campaign 
( 
    Campaign_ID           VARCHAR(10), 
    MKTGID                VARCHAR(10),
    Campaign_Name         VARCHAR(50) NOT NULL UNIQUE, 
    Target_Audience       TEXT NOT NULL, 
    Budget                DECIMAL(10, 2) CHECK (Budget > 0), 
    Start_Date            DATE NOT NULL, 
    End_Date              DATE NOT NULL,
    MChannel 			  ENUM('Social Media', 'TV', 'Email', 'Radio') NOT NULL, 
    Engagement_Produced   INT CHECK (Engagement_Produced >= 0),
    CONSTRAINT MARKETING_PK PRIMARY KEY (Campaign_ID),
    CONSTRAINT MARKETING_FK FOREIGN KEY (MKTGID) REFERENCES MARKETING_STRATEGIST(MKTGID)
);

-- Adding a trigger to check for date validation

DELIMITER //

CREATE TRIGGER validate_dates 
BEFORE INSERT ON Marketing_Campaign
FOR EACH ROW
BEGIN
    IF NEW.End_Date < NEW.Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'End_Date must be greater than or equal to Start_Date.';
    END IF;
END;

//

DELIMITER ;

INSERT INTO Marketing_Campaign (Campaign_ID, MKTGID, Campaign_Name, Target_Audience, Budget, Start_Date, End_Date, MChannel, Engagement_Produced) VALUES 
('MC001', 'M001', 'Campaign Alpha', 'Tech Enthusiasts', 5000.00, '2023-01-01', '2023-03-01', 'Social Media', 1500),
('MC002', 'M002', 'Campaign Beta', 'Young Adults', 6000.00, '2023-04-01', '2023-06-01', 'TV', 2000),
('MC003', 'M003', 'Campaign Gamma', 'Small Businesses', 7000.00, '2023-07-01', '2023-09-01', 'Email', 1800);



 -- #######################################################################################################################################################
 
 CREATE TABLE Product 
	( 
	Product_ID 						VARCHAR(10) NOT NULL UNIQUE, 
	Campaign_ID 					VARCHAR(10), 
    Product_Name 					VARCHAR(50) NOT NULL UNIQUE, 
	Release_Version 				VARCHAR(10) NOT NULL,
	Release_Date 					DATE NOT NULL, 
	Development_Start_Date 			DATE NOT NULL, 
	Development_Status 				ENUM('Ongoing', 'Completed', 'Paused') NOT NULL, 
    Expected_Date_of_Completion 	DATE NOT NULL, 
    Actual_Date_of_Completion 		DATE DEFAULT NULL, 
CONSTRAINT PRODUCT_PK PRIMARY KEY PRODUCT(PRODUCT_ID),
CONSTRAINT PRODUCT_FK FOREIGN KEY (CAMPAIGN_ID) REFERENCES Marketing_Campaign (CAMPAIGN_ID)
);

-- Create a trigger to add actual date of completion once the development status is set to completed


DELIMITER $$

CREATE TRIGGER UpdateActualDateOfCompletion
BEFORE UPDATE ON Product
FOR EACH ROW
BEGIN
    -- Check if Development_Status is being changed to 'Completed'
    IF NEW.Development_Status = 'Completed' AND OLD.Development_Status <> 'Completed' THEN
        SET NEW.Actual_Date_of_Completion = CURDATE();
    END IF;
END $$

DELIMITER ;

-- Insert triggers to enforce release_date and expected_date_of_completion constraints

DELIMITER $$

CREATE TRIGGER CheckReleaseDate
BEFORE INSERT ON Product
FOR EACH ROW
BEGIN
    IF NEW.Release_Date < NEW.Development_Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Release_Date must be greater than or equal to Development_Start_Date.';
    END IF;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER CheckExpectedCompletionDate
BEFORE INSERT ON Product
FOR EACH ROW
BEGIN
    IF NEW.Expected_Date_of_Completion < NEW.Development_Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Expected_Date_of_Completion must be greater than or equal to Development_Start_Date.';
    END IF;
END $$

DELIMITER ;

-- Update triggers to enforce release_date and expected_date_of_completion constraints

DELIMITER $$

CREATE TRIGGER CheckReleaseDateUpdate
BEFORE UPDATE ON Product
FOR EACH ROW
BEGIN
    IF NEW.Release_Date < NEW.Development_Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Release_Date must be greater than or equal to Development_Start_Date.';
    END IF;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER CheckExpectedCompletionDateUpdate
BEFORE UPDATE ON Product
FOR EACH ROW
BEGIN
    IF NEW.Expected_Date_of_Completion < NEW.Development_Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Expected_Date_of_Completion must be greater than or equal to Development_Start_Date.';
    END IF;
END $$

DELIMITER ;


-- Create DEVELOPER table
CREATE TABLE DEVELOPER
(
    DEVID VARCHAR(10) PRIMARY KEY,
    DPRODUCT_ID VARCHAR(10),
    CONSTRAINT DEV_FK FOREIGN KEY (DEVID) REFERENCES EMPLOYEE(DEVID),
    CONSTRAINT DPRODUCT_FK FOREIGN KEY (DPRODUCT_ID) REFERENCES PRODUCT(Product_ID)
);


INSERT INTO Product (Product_ID, Campaign_ID, Product_Name, Release_Version, Release_Date, Development_Start_Date, Development_Status, Expected_Date_of_Completion, Actual_Date_of_Completion)VALUES 
('P001', 'MC001', 'AlphaBot', '1.0', '2023-03-15', '2022-12-01', 'Completed', '2023-03-10', '2023-03-12'),
('P002', 'MC002', 'BetaBot', '2.0', '2023-06-15', '2023-01-01', 'Completed', '2023-06-10', '2023-06-12'),
('P003', 'MC003', 'GammaApp', '1.0', '2023-09-15', '2023-04-01', 'Ongoing', '2023-10-01', NULL),
('P004', NULL, 'StandaloneTool', '1.5', '2023-12-01', '2023-08-01', 'Ongoing', '2024-01-15', NULL);


INSERT INTO DEVELOPER (DEVID, DPRODUCT_ID)VALUES 
('D001', 'P001'),
('D002', 'P002'),
('D003', 'P003'),
('D004', 'P004');



-- #######################################################################################################################################################


DROP TABLE IF EXISTS Sales;

CREATE TABLE Sales
(
    Sale_ID          VARCHAR(10) NOT NULL UNIQUE,
    Product_ID       VARCHAR(10),
    Client_ID        VARCHAR(10),
    Sale_Date        DATE NOT NULL,
    Sale_Quantity    INT NOT NULL,
    Sale_Rate        DECIMAL(10, 2) NOT NULL CHECK (Sale_Rate > 0),
    
    CONSTRAINT SALES_PK PRIMARY KEY (Sale_ID),
    CONSTRAINT SALES_FK FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
    CONSTRAINT SALES_FK2 FOREIGN KEY (Client_ID) REFERENCES Clients(Client_ID)
);


-- Adding the trigger for Sale Date validation

DELIMITER //

CREATE TRIGGER validate_sale_date
BEFORE INSERT ON Sales
FOR EACH ROW
BEGIN
    IF NEW.Sale_Date > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sale_Date cannot be greater than the current date.';
    END IF;
END;

//

DELIMITER ;

INSERT INTO Sales (Sale_ID, Product_ID, Client_ID, Sale_Date, Sale_Quantity, Sale_Rate)VALUES 
('S001', 'P001', 'C001', '2023-03-20', 10, 2500.00),
('S002', 'P001', 'C002', '2023-03-25', 5, 2600.00),
('S003', 'P002', 'C003', '2023-06-20', 15, 3000.00),
('S004', 'P002', 'C004', '2023-07-01', 7, 3100.00),
('S005', 'P003', 'C005', '2023-10-10', 20, 2000.00),
('S006', 'P004', 'C006', '2023-11-15', 8, 2200.00);



-- #######################################################################################################################################################

-- Queries 

-- Q) UNARY JOINT FOR SUPERVISOR 
SELECT E.EMPLOYEE_ID, E.EMPNAME, M.EMPNAME AS Supervisor
FROM EMPLOYEE E, EMPLOYEE M
WHERE E.SUPERVISORID = M.EMPLOYEE_ID;

-- #####################################################################################################################################################

-- Q) Find the Most Engaged Marketing Campaign for Each Strategist

SELECT MC.MKTGID, E.EmpName AS Strategist_Name, MC.Campaign_Name, MC.Engagement_Produced
FROM Marketing_Campaign MC JOIN Marketing_Strategist MS ON MC.MKTGID = MS.MKTGID JOIN Employee E ON MS.MKTGID = E.MKTGID
WHERE Engagement_Produced = (
        SELECT MAX(Engagement_Produced) 
        FROM Marketing_Campaign 
        WHERE Marketing_Campaign.MKTGID = MC.MKTGID
    );

-- #####################################################################################################################################################

-- Q) Multi-Table Join: Find Sales Data Along with Associated Campaign and Product (Sales amount added to this)

SELECT S.Sale_ID, S.Sale_Date, S.Sale_Quantity, S.Sale_Rate, (S.Sale_Quantity * S.Sale_Rate) AS Sales_Amount, P.Product_Name, MC.Campaign_Name, C.Client_Name
FROM Sales S JOIN Product P ON S.Product_ID = P.Product_ID LEFT JOIN Marketing_Campaign MC ON P.Campaign_ID = MC.Campaign_ID JOIN Clients C ON S.Client_ID = C.Client_ID;

-- #####################################################################################################################################################

-- Q) List Products with Delayed Completion (Actual Completion > Expected)

SELECT P.Product_Name, P.Development_Status, P.Expected_Date_of_Completion, P.Actual_Date_of_Completion
FROM Product P
WHERE P.Actual_Date_of_Completion > P.Expected_Date_of_Completion;
    
-- #####################################################################################################################################################

-- Q) Subquery: Find the Employee Who Worked on the Most Campaigns

SELECT E.EmpName, COUNT(MC.Campaign_ID) AS Campaigns_Managed
FROM Employee E JOIN Marketing_Strategist MS ON E.MKTGID = MS.MKTGID JOIN Marketing_Campaign MC ON MS.MKTGID = MC.MKTGID
GROUP BY E.Employee_ID
HAVING Campaigns_Managed = (
							SELECT MAX(Campaigns_Count)
							FROM (
								SELECT COUNT(MC.Campaign_ID) AS Campaigns_Count
								FROM Marketing_Strategist MS JOIN Marketing_Campaign MC ON MS.MKTGID = MC.MKTGID 
                                GROUP BY MS.MKTGID
                                ) AS SubQuery
    );

-- #####################################################################################################################################################

-- Q) View Product Development Timeline for Ongoing Operations

SELECT P.Product_Name, P.Development_Start_Date, P.Expected_Date_of_Completion, P.Actual_Date_of_Completion, O.Process_Name AS Related_Operation,  O.OPSTATUS AS Operation_Status
FROM Product P CROSS JOIN Operations O
WHERE P.Development_Status = 'Ongoing' AND O.OPSTATUS = 'PENDING';

-- #####################################################################################################################################################

-- Q) Identify Top Clients by Total Sales Revenue

SELECT C.Client_Name, C.Industry, SUM(S.Sale_Quantity * S.Sale_Rate) AS Total_Revenue
FROM Sales S JOIN Clients C ON S.Client_ID = C.Client_ID
GROUP BY C.Client_ID, C.Client_Name, C.Industry
ORDER BY Total_Revenue DESC
LIMIT 5;


-- ###################################################### END OF CODE ##################################################################################


