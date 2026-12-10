DROP PROCEDURE IF EXISTS Remove_Organization_Data;
DROP PROCEDURE IF EXISTS Generate_Sustainability_Report;

# INSERT OPERATIONS-------------------------------------------
# Insert a new piece of equipment
SELECT * FROM EQUIPMENT;
INSERT INTO EQUIPMENT (Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
VALUES (1046, 1250.5, 500, '2025-11-10', 'SM-80', 15);
SELECT * FROM EQUIPMENT;

# Insert a new supplier
SELECT * FROM SUPPLIER;
INSERT INTO SUPPLIER (Supplier_ID, Name, Email, Phone_Number, Street, City, Postal_Code, Country)
VALUES (30, 'EcoGoods Corp', 'contact@ecogoods.com', '587-555-0199', '123 Green Way', 'Calgary', 'T2P 1A1', 'Canada');
SELECT * FROM SUPPLIER;


# UPDATE OPERATIONS--------------------------------------------
# Update how long a piece of equipment has been operating for 
SELECT * FROM EQUIPMENT;
UPDATE EQUIPMENT
SET Operating_Hours = 1325.5
WHERE Equipment_Number = 1046 AND Organization_ID = 15;
SELECT * FROM EQUIPMENT;

# Update a supplier's name and number
SELECT * FROM SUPPLIER;
UPDATE SUPPLIER
SET Name = 'BrownLeaf Packaging', Phone_Number = '587-555-9988'
WHERE Supplier_ID = 23;
SELECT * FROM SUPPLIER;


# DELETE OPERATIONS---------------------------------------------
# Remove a suggestion
SELECT * FROM SUGGESTION;
DELETE FROM SUGGESTION
WHERE Suggestion_ID = 12 AND Difficulty = 'Medium';
SELECT * FROM SUGGESTION;

# Remove an organization's method of transport
SELECT * FROM TRANSPORT_METHOD;
DELETE FROM TRANSPORT_METHOD
WHERE Transport_ID = 42;
SELECT * FROM TRANSPORT_METHOD;


# SELECT WITH FILTER OPERATIONS---------------------------------------------
# Find equipment with operating hours between 1000 and 5000 that require tracking
SELECT Model_Number, Operating_Hours, Last_Maintenance_Date
FROM EQUIPMENT
WHERE Operating_Hours BETWEEN 1000 AND 5000 AND Last_Maintenance_Date < '2026-06-01';

# Find facilities located in specific cities or matching a street pattern
SELECT Facility_ID, Name, City, Phone_Number, Street
FROM FACILITY
WHERE City = 'Calgary' OR Street LIKE '%N';

# Find suppliers located in specific countries
SELECT Supplier_ID, Name, Country, Email
FROM SUPPLIER
WHERE Country IN ('Canada', 'USA', 'Germany');

# Find communities with a high population and specific impact metrics
SELECT Community_ID, Name, Population, Impact
FROM COMMUNITY
WHERE Population > 10000 AND Impact = 'Positive';


# SELECT WITH ORDER BY, DISTINCT OR LIMIT OPERATIONS---------------------------------------------
# Find the top 5 equipment entries with the highest operating hours
SELECT Organization_ID, Model_Number, Operating_Hours
FROM EQUIPMENT
ORDER BY Operating_Hours DESC 
LIMIT 5;


# Retrieve unique material types ordered alphabetically
SELECT DISTINCT Type
FROM PRODUCT
ORDER BY Type ASC;

# SELECT USING AGGREGATE FUNCTIONS -------------------------------------------- 3
# How much water was consumed in production during a specified period for all organizations
SELECT RECORD.Date_Recorded, SUM(Quantity) as Total
FROM RECORD
INNER JOIN WATER ON
RECORD.Record_Number = WATER.Record_Number
WHERE WATER.Water_Usage = 'Production' AND Date_Recorded >= '2025-01-01'
GROUP BY Date_Recorded;

# Find the product with the most recycled content
SELECT Product_ID, Type, Recycled_Content
FROM PRODUCT
WHERE Recycled_Content = (SELECT MAX(Recycled_Content) FROM PRODUCT);

# Count the different types of transport available for an organization
SELECT COUNT(DISTINCT Type) as Different_Transport_Num_Used
FROM TRANSPORT_METHOD
WHERE Organization_ID = 7;

# SELECT USING GROUP BY & HAVING -------------------------------------------- 2
# Retrieve how much waste was handled through each waste method 
SELECT WASTE.Disposal_Method, Date_Recorded, SUM(Quantity) as Total
FROM RECORD
INNER JOIN WASTE ON
WASTE.Record_Number = RECORD.Record_Number
GROUP BY RECORD.Date_Recorded, WASTE.Disposal_Method;

# Find organizations that have average emissions greater than 5000 units
SELECT RECORD.Organization_ID, AVG(Quantity) as Average_Emissions
FROM RECORD
INNER JOIN EMISSIONS ON
RECORD.Record_Number = EMISSIONS.Record_Number
GROUP BY RECORD.Organization_ID
HAVING AVG(Quantity) > 5000;

# SELECT WITH INNER JOIN -------------------------------------------- 3
# View all organizations and their relative community information
SELECT ORGANIZATION.Name AS Organization_Name, COMMUNITY.Name AS Community_Name, COMMUNITY.Impact, COMMUNITY.Assessment_Date
FROM COMMUNITY
INNER JOIN ORGANIZATION ON
ORGANIZATION.Community_ID = COMMUNITY.Community_ID;

# View SustainabilityGoals and their suggestions they have received
SELECT SUSTAINABILITY_GOAL.End_Goal, SUGGESTION.*
FROM SUGGESTION
INNER JOIN ORGANIZATION_SUGGESTION ON
ORGANIZATION_SUGGESTION.Suggestion_ID = SUGGESTION.Suggestion_ID
INNER JOIN ORGANIZATION ON
ORGANIZATION_SUGGESTION.Organization_ID = ORGANIZATION.Organization_ID
INNER JOIN SUSTAINABILITY_GOAL ON
ORGANIZATION.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID;

# List organizations that have transport related sustainability goals and their transport types
SELECT TRANSPORT_METHOD.Organization_ID, TRANSPORT_METHOD.Type, TRANSPORT_METHOD.End_Goal
FROM TRANSPORT_METHOD
INNER JOIN SUSTAINABILITY_GOAL ON
SUSTAINABILITY_GOAL.End_Goal = TRANSPORT_METHOD.End_Goal;

# SELECT WITH LEFT/RIGHT JOIN -------------------------------------------- 2
# Show products supplied by local suppliers, and the supplier names
SELECT ORGANIZATION.Name as Organization, ORGANIZATION.City, SUPPLIER.Name AS Local_Supplier
FROM ORGANIZATION
LEFT JOIN SUPPLIER ON
SUPPLIER.City = ORGANIZATION.City;

# How much clean energy is the organization using
SELECT ORGANIZATION.Name, IFNULL(SUM(RECORD.Quantity), 0) AS Total_Energy
FROM RECORD
RIGHT JOIN ENERGY ON
RECORD.Record_Number = ENERGY.Record_Number
RIGHT JOIN ORGANIZATION ON
ORGANIZATION.Organization_ID = ENERGY.Organization_ID
AND RECORD.Type IN ('Solar', 'Wind')
GROUP BY ORGANIZATION.Name;


# SELECT COMBINING JOINS & AGGREGATE/FILTERING/GROUPING -------------------------------------------- 1
# Count organizations meeting their sustainability goals by status
SELECT SUSTAINABILITY_GOAL.Status, COUNT(*) AS Total_Organizations
FROM SUSTAINABILITY_GOAL
INNER JOIN ORGANIZATION ON
ORGANIZATION.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID
GROUP BY SUSTAINABILITY_GOAL.Status
ORDER BY SUSTAINABILITY_GOAL.Status ASC;

# STORED PROCEDURES WITH INPUT PARAMETER -------------------------------------------- 2 
# An organization is removed from the database (and all of its corresponding weak entity values)
SELECT * FROM ORGANIZATION;
DELIMITER //
CREATE PROCEDURE Remove_Organization_Data(IN Org_ID INT)
BEGIN
    DELETE FROM ORGANIZATION WHERE Organization_ID = Org_ID;
    SELECT * FROM ORGANIZATION;
    SELECT * FROM RECORD WHERE RECORD.Organization_ID = Org_ID;
    SELECT * FROM EQUIPMENT WHERE EQUIPMENT.Organization_ID = Org_ID;
    SELECT * FROM SUSTAINABILITY_GOAL WHERE SUSTAINABILITY_GOAL.Organization_ID = Org_ID;
END //
DELIMITER ;
CALL Remove_Organization_Data(1);


# Generate a sustainability report for a given organization
# (Includes repairs, emissions, water, waste, energy, recycled content of products, community impact, endgoal, and baseline)
DELIMITER //
CREATE PROCEDURE Generate_Sustainability_Report(IN Org_ID INT)
BEGIN
    SELECT ORGANIZATION.Name AS Organization_Name, SUSTAINABILITY_GOAL.End_Goal, SUSTAINABILITY_GOAL.Baseline, 
    (SELECT SUM(RECORD.Quantity) FROM RECORD INNER JOIN ENERGY ON ENERGY.Organization_ID = RECORD.Organization_ID AND ENERGY.Record_Number = RECORD.Record_Number WHERE RECORD.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID AND RECORD.End_Goal = SUSTAINABILITY_GOAL.End_Goal) AS Total_Energy,
    (SELECT SUM(RECORD.Quantity) FROM RECORD INNER JOIN WATER ON WATER.Organization_ID = RECORD.Organization_ID AND WATER.Record_Number = RECORD.Record_Number WHERE RECORD.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID AND RECORD.End_Goal = SUSTAINABILITY_GOAL.End_Goal) AS Total_Water,
    (SELECT SUM(RECORD.Quantity) FROM RECORD INNER JOIN WASTE ON WASTE.Organization_ID = RECORD.Organization_ID AND WASTE.Record_Number = RECORD.Record_Number WHERE RECORD.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID AND RECORD.End_Goal = SUSTAINABILITY_GOAL.End_Goal) AS Total_Waste,
    (SELECT SUM(RECORD.Quantity) FROM RECORD INNER JOIN EMISSIONS ON EMISSIONS.Organization_ID = RECORD.Organization_ID AND EMISSIONS.Record_Number = RECORD.Record_Number WHERE RECORD.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID AND RECORD.End_Goal = SUSTAINABILITY_GOAL.End_Goal) AS Total_Emissions,
    (SELECT COUNT(*) FROM REPAIRS WHERE REPAIRS.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID AND REPAIRS.End_Goal = SUSTAINABILITY_GOAL.End_Goal) AS Total_Repairs, (SELECT AVG(PRODUCT.Recycled_Content) FROM PRODUCT WHERE PRODUCT.Organization_ID = SUSTAINABILITY_GOAL.Organization_ID AND PRODUCT.End_Goal = SUSTAINABILITY_GOAL.End_Goal) AS Average_Recycled_Content, 
    COMMUNITY.Impact AS Community_Impact
    FROM SUSTAINABILITY_GOAL
    INNER JOIN ORGANIZATION ON
    SUSTAINABILITY_GOAL.Organization_ID = ORGANIZATION.Organization_ID
    LEFT JOIN COMMUNITY ON
    ORGANIZATION.Community_ID = COMMUNITY.Community_ID
    WHERE SUSTAINABILITY_GOAL.Organization_ID = Org_ID;
END //
DELIMITER ;
CALL Generate_Sustainability_Report(13);

