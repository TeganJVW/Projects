# Create the database if it doesn't already exist
CREATE DATABASE IF NOT EXISTS Sustaina;

# Use this database
USE Sustaina;

/*Drop Tables if they exist*/

DROP PROCEDURE IF EXISTS Remove_Organization_Data;
DROP PROCEDURE IF EXISTS Generate_Sustainability_Report;
DROP PROCEDURE IF EXISTS INSERT_ENERGY_RECORD;
DROP PROCEDURE IF EXISTS INSERT_WATER_RECORD;
DROP PROCEDURE IF EXISTS INSERT_WASTE_RECORD;
DROP PROCEDURE IF EXISTS INSERT_EMISSIONS_RECORD;
DROP PROCEDURE IF EXISTS INSERT_MATERIAL_PRODUCT;
DROP PROCEDURE IF EXISTS INSERT_PACKAGING_PRODUCT;
DROP PROCEDURE IF EXISTS INSERT_PACKAGING_MATERIAL_PRODUCT;

DROP TABLE IF EXISTS ORGANIZATION_SUPPLIER;
DROP TABLE IF EXISTS ORGANIZATION_SUGGESTION;
DROP TABLE IF EXISTS ORGANIZATION_FACILITY;
DROP TABLE IF EXISTS SUPPLIER_PRODUCT;

DROP TABLE IF EXISTS ENERGY;
DROP TABLE IF EXISTS EMISSIONS;
DROP TABLE IF EXISTS WASTE;
DROP TABLE IF EXISTS WATER;
DROP TABLE IF EXISTS RECORD;
DROP TABLE IF EXISTS WASTE_AVOIDED;
DROP TABLE IF EXISTS REPAIRS;
DROP TABLE IF EXISTS TRANSPORT_METHOD;
DROP TABLE IF EXISTS SUGGESTION;
DROP TABLE IF EXISTS FACILITY_ACCEPTED_MATERIALS;
DROP TABLE IF EXISTS FACILITY;
DROP TABLE IF EXISTS MATERIALS;
DROP TABLE IF EXISTS PACKAGING;
DROP TABLE IF EXISTS PRODUCT;
DROP TABLE IF EXISTS SUSTAINABILITY_GOAL;
DROP TABLE IF EXISTS SUPPLIER;
DROP TABLE IF EXISTS CERTIFICATIONS;
DROP TABLE IF EXISTS EQUIPMENT;
DROP TABLE IF EXISTS EQUIPMENT_INFO;
DROP TABLE IF EXISTS ORGANIZATION;
DROP TABLE IF EXISTS COMMUNITY;


 /*Create tables */

CREATE TABLE COMMUNITY (
  Community_ID INT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Population INT NOT NULL CHECK (Population >=0),
  Impact VARCHAR(20) NOT NULL,
  Type VARCHAR(50) NOT NULL,
  Assessment_Date DATE NOT NULL
);


CREATE TABLE ORGANIZATION(
  Organization_ID INT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Contact_Email VARCHAR(100) UNIQUE NOT NULL,
  Contact_Number VARCHAR(20) UNIQUE NOT NULL,
  Street VARCHAR(150),
  City VARCHAR(100),
  Postal_Code VARCHAR(15),
  Country VARCHAR(60),
  Community_ID INT,
  FOREIGN KEY (Community_ID) REFERENCES COMMUNITY(Community_ID)
); 

CREATE TABLE EQUIPMENT_INFO(
  Model_Number VARCHAR(50) PRIMARY KEY,
  Name VARCHAR(100) NOT NULL
);

/*Weak entity (depends on ORGANIZATION)*/
CREATE TABLE EQUIPMENT(
  Equipment_Number INT,
  Operating_Hours DECIMAL(10,2) NOT NULL CHECK (Operating_Hours >=0),
  Service_Interval INT NOT NULL CHECK (Service_Interval >0),
  Last_Maintenance_Date DATE NOT NULL,
  Model_Number VARCHAR(50),
  Organization_ID INT,
  PRIMARY KEY (Equipment_Number, Organization_ID),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE,
  FOREIGN KEY (Model_Number) REFERENCES EQUIPMENT_INFO(Model_Number)
);

/*Multivalued table (depends on ORGANIZATION)*/
CREATE TABLE CERTIFICATIONS(
  Certification VARCHAR(100),
  Organization_ID INT,
  PRIMARY KEY (Certification, Organization_ID),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE
);

CREATE TABLE SUPPLIER(
  Supplier_ID INT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100) UNIQUE NOT NULL,
  Phone_Number VARCHAR(20) UNIQUE NOT NULL,
  Street VARCHAR(150),
  City VARCHAR(100),
  Postal_Code VARCHAR(15),
  Country VARCHAR(60)
);

CREATE TABLE ORGANIZATION_SUPPLIER(
  Organization_ID INT,
  Supplier_ID INT,
  PRIMARY KEY (Organization_ID, Supplier_ID),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE,
  FOREIGN KEY (Supplier_ID) REFERENCES SUPPLIER(Supplier_ID) ON DELETE CASCADE
);


/*Weak entity(depends on ORGANIZATION)*/
CREATE TABLE SUSTAINABILITY_GOAL(
  End_Goal VARCHAR(255),
  Baseline VARCHAR(255) NOT NULL,
  Target_Date DATE NOT NULL,
  Status VARCHAR(30) NOT NULL,
  Organization_ID INT UNIQUE,
  PRIMARY KEY (Organization_ID, End_Goal),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE
);

CREATE TABLE PRODUCT (
  Product_ID INT PRIMARY KEY,
  Type VARCHAR(50) NOT NULL,
  Quantity INT NOT NULL CHECK (Quantity >= 0),
  Recycled_Content DECIMAL(5,2) NOT NULL CHECK (Recycled_Content BETWEEN 0 AND 100),
  Organization_ID INT,
  End_Goal VARCHAR(255),
  FOREIGN KEY (Organization_ID, End_Goal) REFERENCES SUSTAINABILITY_GOAL(Organization_ID, End_Goal) ON DELETE SET NULL
);
 
CREATE TABLE SUPPLIER_PRODUCT (
  Product_ID INT,
  Supplier_ID INT,
  PRIMARY KEY (Product_ID, Supplier_ID),
  FOREIGN KEY (Product_ID) REFERENCES PRODUCT(Product_ID) ON DELETE CASCADE,
  FOREIGN KEY (Supplier_ID) REFERENCES SUPPLIER(Supplier_ID) ON DELETE CASCADE
);
  
  /*Subclass of PRODUCT (depends on PRODUCT)*/
CREATE TABLE PACKAGING (
  Product_ID INT PRIMARY KEY,
  Recyclability VARCHAR(50) NOT NULL,
  FOREIGN KEY (Product_ID) REFERENCES PRODUCT(Product_ID) ON DELETE CASCADE
);
 
 /*Subclass of PRODUCT (depends on PRODUCT)*/
CREATE TABLE MATERIALS (
  Manufacturing_Material VARCHAR(100),
  Product_ID INT,
  PRIMARY KEY (Manufacturing_Material, Product_ID),
  FOREIGN KEY (Product_ID) REFERENCES PRODUCT(Product_ID) ON DELETE CASCADE
);
 
CREATE TABLE FACILITY (
  Facility_ID INT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Hours VARCHAR(100) NOT NULL,
  Phone_Number VARCHAR(20) NOT NULL,
  Type VARCHAR(50) NOT NULL,
  Street VARCHAR(150),
  City VARCHAR(100),
  Postal_Code VARCHAR(15),
  Country VARCHAR(60)
);
 
 /*Multivalued table (depends on FACILITY)*/
CREATE TABLE FACILITY_ACCEPTED_MATERIALS (
  Accepted_Material VARCHAR(100) NOT NULL,
  Facility_ID INT,
  PRIMARY KEY (Accepted_Material, Facility_ID),
  FOREIGN KEY (Facility_ID) REFERENCES FACILITY(Facility_ID) ON DELETE CASCADE
);
 
CREATE TABLE ORGANIZATION_FACILITY (
  Organization_ID INT,
  Facility_ID INT,
  PRIMARY KEY (Organization_ID, Facility_ID),
  FOREIGN KEY (Facility_ID) REFERENCES FACILITY(Facility_ID) ON DELETE CASCADE,
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE
);
 
CREATE TABLE SUGGESTION (
  Suggestion_ID INT PRIMARY KEY,
  Description TEXT NOT NULL,
  Category VARCHAR(50) NOT NULL,
  Difficulty VARCHAR(30) NOT NULL,
  Trade_Offs TEXT NOT NULL,
  Estimated_Effects TEXT NOT NULL,
  Suggestion_Date DATE
);
 
CREATE TABLE ORGANIZATION_SUGGESTION (
  Organization_ID INT,
  Suggestion_ID INT,
  PRIMARY KEY (Organization_ID, Suggestion_ID),
  FOREIGN KEY (Suggestion_ID) REFERENCES SUGGESTION(Suggestion_ID) ON DELETE CASCADE,
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE
);
 
 /*Weak entity (depends on ORGANIZATION)*/
CREATE TABLE REPAIRS (
  Repair_Number INT,
  Item VARCHAR(100) NOT NULL,
  Date_Repaired DATE NOT NULL,
  Product_Lifetime_Extension INT NOT NULL CHECK (Product_Lifetime_Extension >= 0),
  Organization_ID INT,
  End_Goal VARCHAR(255),
  PRIMARY KEY(Repair_Number, Organization_ID),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE,
  FOREIGN KEY (Organization_ID, End_Goal)REFERENCES SUSTAINABILITY_GOAL(Organization_ID, End_Goal)
);

CREATE TABLE TRANSPORT_METHOD (
  Transport_ID INT PRIMARY KEY,
  Type VARCHAR(50) NOT NULL,
  Fuel_Type VARCHAR(50) NOT NULL,
  Distance DECIMAL(10,2) NOT NULL CHECK (Distance >= 0),
  Weight DECIMAL(10,2) NOT NULL CHECK (Weight >= 0),
  Emission_Factor DECIMAL(12,6) NOT NULL CHECK (Emission_Factor >= 0),
  Organization_ID INT,
  End_Goal VARCHAR(255),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE,
  FOREIGN KEY (Organization_ID, End_Goal)REFERENCES SUSTAINABILITY_GOAL(Organization_ID, End_Goal) ON DELETE RESTRICT
);


/*Weak entity (depends on REPAIRS)*/
CREATE TABLE WASTE_AVOIDED (
  Waste_Avoided VARCHAR(100),
  Repair_Number INT,
  Organization_ID INT,
  PRIMARY KEY (Waste_Avoided, Repair_Number, Organization_ID),
  FOREIGN KEY (Repair_Number, Organization_ID) REFERENCES REPAIRS (Repair_Number, Organization_ID) ON DELETE CASCADE
);
 
 /*Weak entity (depends on ORGANIZATION)*/
CREATE TABLE RECORD (
  Record_Number INT,
  Date_Recorded DATE NOT NULL,
  Type VARCHAR(50) NOT NULL,
  Quantity DECIMAL(12,2) NOT NULL CHECK (Quantity >=0),
  Organization_ID INT,
  End_Goal VARCHAR(255),
  PRIMARY KEY (Record_Number, Organization_ID),
  FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID) ON DELETE CASCADE,
  FOREIGN KEY (Organization_ID, End_Goal)REFERENCES SUSTAINABILITY_GOAL(Organization_ID, End_Goal)
);
 
 
/* Subclass of RECORD (depends on RECORD)*/
CREATE TABLE WATER (
  Record_Number INT,
  Quantity_Recycled DECIMAL(12,2) NOT NULL CHECK (Quantity_Recycled >= 0),
  Water_Usage VARCHAR(50) NOT NULL,
  Organization_ID INT,
  PRIMARY KEY (Record_Number, Organization_ID),
  FOREIGN KEY (Record_Number, Organization_ID) REFERENCES RECORD(Record_Number, Organization_ID) ON DELETE CASCADE
);
 
 /* Subclass of RECORD (depends on RECORD)*/
CREATE TABLE WASTE (
  Record_Number INT,
  Disposal_Method VARCHAR(100) NOT NULL,
  Organization_ID INT,
  PRIMARY KEY (Record_Number, Organization_ID),
  FOREIGN KEY (Record_Number, Organization_ID) REFERENCES RECORD(Record_Number, Organization_ID) ON DELETE CASCADE
);

 /* Subclass of RECORD (depends on RECORD)*/
CREATE TABLE EMISSIONS (
  Record_Number INT,
  Organization_ID INT,
  PRIMARY KEY (Record_Number, Organization_ID),
  FOREIGN KEY (Record_Number, Organization_ID) REFERENCES RECORD(Record_Number, Organization_ID) ON DELETE CASCADE
);
 
 /* Subclass of RECORD (depends on RECORD)*/
CREATE TABLE ENERGY (
  Record_Number INT,
  Organization_ID INT,
  PRIMARY KEY (Record_Number, Organization_ID),
  FOREIGN KEY (Record_Number, Organization_ID) REFERENCES RECORD(Record_Number, Organization_ID) ON DELETE CASCADE
);


SHOW TABLES;

#----------------------------------------------------------------------------------------------------------------
#For deleting sustainability goals, we want the organization ID to remain in the table so we're handling it with a trigger
DELIMITER //

CREATE TRIGGER DELETE_SUSTAINABILITY_GOAL_CHECK BEFORE DELETE ON SUSTAINABILITY_GOAL
FOR EACH ROW
BEGIN
  UPDATE TRANSPORT_METHOD SET End_Goal = NULL
  WHERE Organization_ID = OLD.Organization_ID AND End_Goal = OLD.End_Goal;
END //
DELIMITER ;

#For deleting Organizations we want to make sure that the sustainability goal doesn't cause issues with transport method
DELIMITER //

CREATE TRIGGER DELETE_ORGANIZATION_CHECK BEFORE DELETE ON ORGANIZATION
FOR EACH ROW
BEGIN
  UPDATE TRANSPORT_METHOD SET End_Goal = NULL AND Organization_ID = NULL
  WHERE Organization_ID = OLD.Organization_ID;
END //
DELIMITER ;

#----------------------------------------------------------------------------------------------------------------
#Ensure disjoint specialization for the RECORD subtypes
DELIMITER // 
CREATE TRIGGER CHECK_ENERGY_DISJOINT BEFORE INSERT ON ENERGY
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM WATER WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM WASTE WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM EMISSIONS WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER CHECK_ENERGY_UPDATE_DISJOINT BEFORE UPDATE ON ENERGY
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM WATER WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM WASTE WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM EMISSIONS WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;

DELIMITER // 
CREATE TRIGGER CHECK_WATER_DISJOINT BEFORE INSERT ON WATER
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM ENERGY WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM WASTE WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM EMISSIONS WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER CHECK_WATER_UPDATE_DISJOINT BEFORE UPDATE ON WATER
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM ENERGY WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM WASTE WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM EMISSIONS WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;


DELIMITER // 
CREATE TRIGGER CHECK_WASTE_DISJOINT BEFORE INSERT ON WASTE
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM WATER WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM ENERGY WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM EMISSIONS WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER CHECK_WASTE_UPDATE_DISJOINT BEFORE UPDATE ON WASTE
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM WATER WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM ENERGY WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM EMISSIONS WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;

DELIMITER // 
CREATE TRIGGER CHECK_EMISSIONS_DISJOINT BEFORE INSERT ON EMISSIONS
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM WATER WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM WASTE WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM ENERGY WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER CHECK_EMISSIONS_UPDATE_DISJOINT BEFORE UPDATE ON EMISSIONS
FOR EACH ROW
BEGIN
  IF EXISTS(SELECT 1 FROM WATER WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM WASTE WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  OR EXISTS(SELECT 1 FROM ENERGY WHERE Record_Number = NEW.Record_Number AND Organization_ID = NEW.Organization_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Disjoint specialization violation.';
  END IF;
END//
DELIMITER ;

#To ensure a RECORD cannot exist on its own (total specialization)
DELIMITER // 
CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_RECORD BEFORE INSERT ON RECORD
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a RECORD.';
  END IF;
END//
DELIMITER ;
#And to ensure that the subclasses cannot exist separate of the superclass
DELIMITER // 
CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_ENERGY BEFORE INSERT ON ENERGY
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a RECORD.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_EMISSIONS BEFORE INSERT ON EMISSIONS
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a RECORD.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_WATER BEFORE INSERT ON WATER
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a RECORD.';
  END IF;
END//
DELIMITER ;
DELIMITER // 
CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_WASTE BEFORE INSERT ON WASTE
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a RECORD.';
  END IF;
END//
DELIMITER ;

#To ensure orphan subtypes cannot exist on their own, enforce direct RECORD deletion
DELIMITER //
CREATE TRIGGER DELETING_ENERGY BEFORE DELETE ON ENERGY
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Attempted subclass deletion; violation of subclass total specialization - delete the RECORD instead.';
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER DELETING_EMISSIONS BEFORE DELETE ON EMISSIONS
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Attempted subclass deletion; violation of subclass total specialization - delete the RECORD instead.';
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER DELETING_WASTE BEFORE DELETE ON WASTE
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Attempted subclass deletion; violation of subclass total specialization - delete the RECORD instead.';
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER DELETING_WATER BEFORE DELETE ON WATER
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Attempted subclass deletion; violation of subclass total specialization - delete the RECORD instead.';
END //
DELIMITER ;

#Procedures for inserting the subtypes for RECORD
DELIMITER //
CREATE PROCEDURE INSERT_ENERGY_RECORD(IN New_Record_Number INT, IN New_Date_Recorded DATE, IN New_Type VARCHAR(50), IN New_Quantity DECIMAL(12, 2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255))
BEGIN
#Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Allow insertion of values into RECORD via this procedure
  SET @insertWithProcedure = 1;
  #Insert the RECORD parameters
  INSERT INTO RECORD(Record_Number, Date_Recorded, Type, Quantity, Organization_ID, End_Goal)
  VALUES (New_Record_Number, New_Date_Recorded, New_Type, New_Quantity, New_Org_ID, New_End_Goal);
  
  #Insert into ENERGY
  INSERT INTO ENERGY(Record_Number, Organization_ID)
  VALUES (New_Record_Number, New_Org_ID);
  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE INSERT_EMISSIONS_RECORD(IN New_Record_Number INT, IN New_Date_Recorded DATE, IN New_Type VARCHAR(50), IN New_Quantity DECIMAL(12, 2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255))
BEGIN
#Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Allow insertion of values into RECORD via this procedure
  SET @insertWithProcedure = 1;
  #Insert the RECORD parameters
  INSERT INTO RECORD(Record_Number, Date_Recorded, Type, Quantity, Organization_ID, End_Goal)
  VALUES (New_Record_Number, New_Date_Recorded, New_Type, New_Quantity, New_Org_ID, New_End_Goal);
  
  #Insert into EMISSIONS
  INSERT INTO EMISSIONS(Record_Number, Organization_ID)
  VALUES (New_Record_Number, New_Org_ID);

  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE INSERT_WASTE_RECORD(IN New_Record_Number INT, IN New_Date_Recorded DATE, IN New_Type VARCHAR(50), IN New_Quantity DECIMAL(12, 2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255), IN New_Disposal_Method VARCHAR(100))
BEGIN
#Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Allow insertion of values into RECORD via this procedure
  SET @insertWithProcedure = 1;
  #Insert the RECORD parameters
  INSERT INTO RECORD(Record_Number, Date_Recorded, Type, Quantity, Organization_ID, End_Goal)
  VALUES (New_Record_Number, New_Date_Recorded, New_Type, New_Quantity, New_Org_ID, New_End_Goal);
  
  #Insert into WASTE
  INSERT INTO WASTE(Record_Number, Disposal_Method, Organization_ID)
  VALUES (New_Record_Number, New_Disposal_Method, New_Org_ID);

  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE INSERT_WATER_RECORD(IN New_Record_Number INT, IN New_Date_Recorded DATE, IN New_Type VARCHAR(50), IN New_Quantity DECIMAL(12, 2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255), IN New_Quantity_Recycled DECIMAL(12,2), IN New_Water_Usage VARCHAR(50))
BEGIN
#Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Allow insertion of values into RECORD via this procedure
  SET @insertWithProcedure = 1;
  #Insert the RECORD parameters
  INSERT INTO RECORD(Record_Number, Date_Recorded, Type, Quantity, Organization_ID, End_Goal)
  VALUES (New_Record_Number, New_Date_Recorded, New_Type, New_Quantity, New_Org_ID, New_End_Goal);
  
  #Insert into WATER
  INSERT INTO WATER(Record_Number, Quantity_Recycled, Water_Usage, Organization_ID)
  VALUES (New_Record_Number, New_Quantity_Recycled, New_Water_Usage, New_Org_ID);

  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //

DELIMITER ;
#----------------------------------------------------------------------------------------------------------------
#To ensure a PRODUCT cannot exist on its own (total specialization)
DELIMITER // 

CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_PRODUCT BEFORE INSERT ON PRODUCT
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a PRODUCT.';
  END IF;
END//

DELIMITER ;

#And the same for its subclasses
DELIMITER // 

CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_PACKAGING BEFORE INSERT ON PACKAGING
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a PRODUCT.';
  END IF;
END//

DELIMITER ;

DELIMITER // 

CREATE TRIGGER TOTAL_SPECIALIZATION_CHECK_MATERIALS BEFORE INSERT ON MATERIALS
FOR EACH ROW
BEGIN
  IF @insertWithProcedure IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. Use a stored procedure to insert a PRODUCT.';
  END IF;
END//

DELIMITER ;

#Check deletion of subclasses
DELIMITER //
CREATE TRIGGER DELETING_MATERIALS BEFORE DELETE ON MATERIALS
FOR EACH ROW
BEGIN
  IF NOT EXISTS (SELECT 1 FROM PACKAGING WHERE Product_ID = OLD.Product_ID)
  AND NOT EXISTS (SELECT 1 FROM MATERIALS WHERE Product_ID = OLD.Product_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. PRODUCT must belong to at least one subtype.';
  END IF;
END //

DELIMITER ;

DELIMITER //
CREATE TRIGGER DELETING_PACKAGING BEFORE DELETE ON PACKAGING
FOR EACH ROW
BEGIN
  IF NOT EXISTS (SELECT 1 FROM MATERIALS WHERE Product_ID = OLD.Product_ID)
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. PRODUCT must belong to at least one subtype.';
  END IF;
END //

DELIMITER ;

#Prevent subtypes from changing Product_ID
DELIMITER //
CREATE TRIGGER UPDATING_MATERIALS BEFORE UPDATE ON MATERIALS
FOR EACH ROW
BEGIN
  IF NEW.Product_ID <> OLD.Product_ID
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. You cannot change subtype IDs, refer to PRODUCT.';
  END IF;
END //
DELIMITER ;
DELIMITER //
CREATE TRIGGER UPDATING_PACKAGING BEFORE UPDATE ON PACKAGING
FOR EACH ROW
BEGIN
  IF NEW.Product_ID <> OLD.Product_ID
  THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Total specialization violation. You cannot change subtype IDs, refer to PRODUCT.';
  END IF;
END //
DELIMITER ;

#Procedures for inserting the subtypes for PRODUCT
#Inserting material
DELIMITER //
CREATE PROCEDURE INSERT_MATERIAL_PRODUCT(IN New_Product_ID INT, IN New_Type VARCHAR(50), IN New_Quantity INT, IN New_Recycled_Content DECIMAL(5,2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255), IN New_Manufacturing_Material VARCHAR(100))
BEGIN
  #Since manufacturing matieral is a multivalued attribute we want to be able to reuse this
  #without creating duplicate products or receiving errors
  DECLARE productAlreadyExists INT DEFAULT 0;
  #Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Check if the PRODUCT already exists
  SELECT COUNT(*) INTO productAlreadyExists FROM PRODUCT
  WHERE New_Product_ID = Product_ID;
  #Allow insertion of values into PRODUCT via this procedure
  SET @insertWithProcedure = 1;

  #If the PRODUCT doesn't exist, insert it
  IF productAlreadyExists = 0 THEN
    #Insert the PRODUCT parameters
    INSERT INTO PRODUCT(Product_ID, Type, Quantity, Recycled_Content, Organization_ID, End_Goal)
    VALUES (New_Product_ID, New_Type, New_Quantity, New_Recycled_Content, New_Org_ID, New_End_Goal);
  END IF;
  #Insert into MATERIALS
  INSERT INTO MATERIALS(Manufacturing_Material, Product_ID)
  VALUES (New_Manufacturing_Material, New_Product_ID);

  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //

DELIMITER ;

#Inserting Packaging
DELIMITER //

CREATE PROCEDURE INSERT_PACKAGING_PRODUCT(IN New_Product_ID INT, IN New_Type VARCHAR(50), IN New_Quantity INT, IN New_Recycled_Content DECIMAL(5,2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255), IN New_Recyclability VARCHAR(50))
BEGIN
#Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Allow insertion of values into PRODUCT via this procedure
  SET @insertWithProcedure = 1;
  #Insert the PRODUCT parameters
  INSERT INTO PRODUCT(Product_ID, Type, Quantity, Recycled_Content, Organization_ID, End_Goal)
  VALUES (New_Product_ID, New_Type, New_Quantity, New_Recycled_Content, New_Org_ID, New_End_Goal);

  #Insert into PACKAGING
  INSERT INTO PACKAGING(Product_ID, Recyclability)
  VALUES (New_Product_ID, New_Recyclability);

  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //

DELIMITER ;

#Inserting overlapping material/packaging product
DELIMITER //

CREATE PROCEDURE INSERT_PACKAGING_MATERIAL_PRODUCT(IN New_Product_ID INT, IN New_Type VARCHAR(50), IN New_Quantity INT, IN New_Recycled_Content DECIMAL(5,2), IN New_Org_ID INT, IN New_End_Goal VARCHAR(255), IN New_Manufacturing_Material VARCHAR(100), IN New_Recyclability VARCHAR(50))
BEGIN
  #Since manufacturing matieral is a multivalued attribute we want to be able to reuse this
  #without creating duplicate products or receiving errors
  DECLARE productAlreadyExists INT DEFAULT 0;
  DECLARE packagingAlreadyExists INT DEFAULT 0;
#Declare error exception in case one of the functions fails
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SET @insertWithProcedure = NULL;
    ROLLBACK;
    RESIGNAL;
  END;
  START TRANSACTION;
  #Check if the PRODUCT already exists
  SELECT COUNT(*) INTO productAlreadyExists FROM PRODUCT
  WHERE New_Product_ID = Product_ID;

  #Check if the PACKAGING already exists
  SELECT COUNT(*) INTO packagingAlreadyExists FROM PACKAGING
  WHERE New_Product_ID = Product_ID;

  #Allow insertion of values into PRODUCT via this procedure
    SET @insertWithProcedure = 1;
  #If the PRODUCT doesn't exist, insert it
  IF productAlreadyExists = 0 THEN
    #Insert the PRODUCT parameters
    INSERT INTO PRODUCT(Product_ID, Type, Quantity, Recycled_Content, Organization_ID, End_Goal)
    VALUES (New_Product_ID, New_Type, New_Quantity, New_Recycled_Content, New_Org_ID, New_End_Goal);
  END IF;
  #If the PACKAGING doesn't exist, insert it 
  IF packagingAlreadyExists = 0 THEN
    #Insert into PACKAGING
    INSERT INTO PACKAGING(Product_ID, Recyclability)
    VALUES (New_Product_ID, New_Recyclability);
  END IF;

  #Insert into MATERIALS
  INSERT INTO MATERIALS(Manufacturing_Material, Product_ID)
  VALUES (New_Manufacturing_Material, New_Product_ID);

  #Set it back to NULL so direct inserts cannot occur
  SET @insertWithProcedure = NULL;
  COMMIT;
END //

DELIMITER ;

SHOW TRIGGERS;