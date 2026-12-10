#Testing for the Sustaina database
#Run SustainaDatabase.sql and SustainaValues.sql first, then this file.
#Run it before SustainaQueries.sql because that file deletes organization 1 at the end.
#CALL RUN_SUSTAINA_TESTS() shows a table of all the tests with PASS or FAIL and a summary at the bottom.

#Most tests run inside a transaction and get rolled back so nothing is changed.
#The INSERT_..._RECORD and INSERT_..._PRODUCT procedures commit by themselves, so the tests that call them
#delete the test rows afterwards. T64 checks that every table still has the same number of rows.

#T1-T21   constraints that should give an error (T18-T21 are the UNIQUE ones)
#T22-T27  constraints that should accept the data
#T28-T50  structure (weak entities, subclasses, total/disjoint/overlapping specialization)
#T51-T56  INSERT, UPDATE and DELETE
#T57-T63  SELECT queries
#T64      check the data didn't change

DROP PROCEDURE IF EXISTS RUN_SUSTAINA_TESTS;

DELIMITER //
CREATE PROCEDURE RUN_SUSTAINA_TESTS()
BEGIN
    DECLARE start_counts TEXT; #row count of every table at the start, T64 compares it at the end

    SET @insertWithProcedure = NULL; #make sure the procedure flag starts as NULL

    SELECT CONCAT_WS(',',
        (SELECT COUNT(*) FROM COMMUNITY), (SELECT COUNT(*) FROM ORGANIZATION), (SELECT COUNT(*) FROM EQUIPMENT_INFO),
        (SELECT COUNT(*) FROM EQUIPMENT), (SELECT COUNT(*) FROM CERTIFICATIONS), (SELECT COUNT(*) FROM SUPPLIER),
        (SELECT COUNT(*) FROM ORGANIZATION_SUPPLIER), (SELECT COUNT(*) FROM SUSTAINABILITY_GOAL), (SELECT COUNT(*) FROM PRODUCT),
        (SELECT COUNT(*) FROM SUPPLIER_PRODUCT), (SELECT COUNT(*) FROM PACKAGING), (SELECT COUNT(*) FROM MATERIALS),
        (SELECT COUNT(*) FROM FACILITY), (SELECT COUNT(*) FROM FACILITY_ACCEPTED_MATERIALS), (SELECT COUNT(*) FROM ORGANIZATION_FACILITY),
        (SELECT COUNT(*) FROM SUGGESTION), (SELECT COUNT(*) FROM ORGANIZATION_SUGGESTION), (SELECT COUNT(*) FROM REPAIRS),
        (SELECT COUNT(*) FROM TRANSPORT_METHOD), (SELECT COUNT(*) FROM WASTE_AVOIDED), (SELECT COUNT(*) FROM RECORD),
        (SELECT COUNT(*) FROM WATER), (SELECT COUNT(*) FROM WASTE), (SELECT COUNT(*) FROM EMISSIONS), (SELECT COUNT(*) FROM ENERGY))
    INTO start_counts;

    #table to hold the results
    DROP TEMPORARY TABLE IF EXISTS TEST_RESULTS;
    CREATE TEMPORARY TABLE TEST_RESULTS (
        Test_No INT AUTO_INCREMENT PRIMARY KEY,
        Test VARCHAR(5),
        Area VARCHAR(30),
        Description VARCHAR(150),
        Expected VARCHAR(100),
        Actual VARCHAR(100),
        Result VARCHAR(4)
    );

    #----------------------------------------------------------------------------------------------------------------
    #CONSTRAINTS - these should all give an error
    #the handler saves the error number so we can compare it to the one we expect
    #----------------------------------------------------------------------------------------------------------------

    #T1 - org ID 1 is already used, should be error 1062 (duplicate key)
    BEGIN
        DECLARE err INT DEFAULT 0; #0 means no error happened
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number, Street, City, Postal_Code, Country, Community_ID)
        VALUES (1, 'DUPLICATE', 'email@address.ca', '403-555-0000', '1420 Ave SW', 'Calgary', 'T2T 0C8', 'Canada', 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T1', 'Constraint (reject)', 'Duplicate organization ID (1)', 'Error 1062',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1062, 'PASS', 'FAIL'));
    END;

    #T2 - same org/supplier pair twice, 1062
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION_SUPPLIER (Organization_ID, Supplier_ID) VALUES (1, 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T2', 'Constraint (reject)', 'Org 1 and supplier 1 linked twice', 'Error 1062',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1062, 'PASS', 'FAIL'));
    END;

    #T3 - org with no name, Name is NOT NULL so 1048
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number) VALUES (99, NULL, 'test@testorg.ca', '403-555-0199');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T3', 'Constraint (reject)', 'Organization with no name', 'Error 1048',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1048, 'PASS', 'FAIL'));
    END;

    #T4 - name is 101 characters but the column is VARCHAR(100), should be 1406
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number) VALUES (99, REPEAT('A', 101), 'test@testorg.ca', '403-555-0199');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T4', 'Constraint (reject)', 'Organization name 101 characters long (limit 100)', 'Error 1406',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1406, 'PASS', 'FAIL'));
    END;

    #T5 - community 999 doesn't exist, foreign key error 1452
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number, Community_ID) VALUES (99, 'Test Org', 'test@testorg.ca', '403-555-0199', 999);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T5', 'Constraint (reject)', 'Organization in community 999, which doesn''t exist', 'Error 1452',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1452, 'PASS', 'FAIL'));
    END;

    #T6 - model number isn't in EQUIPMENT_INFO, 1452
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO EQUIPMENT (Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
        VALUES (2001, 100, 500, '2026-01-01', 'NO-SUCH-MODEL', 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T6', 'Constraint (reject)', 'Equipment with a model number not in EQUIPMENT_INFO', 'Error 1452',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1452, 'PASS', 'FAIL'));
    END;

    #T7 - WATER row for a record that doesn't exist, 1452
    #we set the flag ourselves so the total specialization trigger lets it through and the FK check gets tested
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SET @insertWithProcedure = 1;
        INSERT INTO WATER (Record_Number, Quantity_Recycled, Water_Usage, Organization_ID) VALUES (9999, 0, 'Cleaning', 1);
        SET @insertWithProcedure = NULL;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T7', 'Constraint (reject)', 'WATER row for a record that doesn''t exist', 'Error 1452',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1452, 'PASS', 'FAIL'));
    END;

    #T8 - record for org 1 using org 2's goal, the composite FK should give 1452
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_ENERGY_RECORD(9001, '2026-10-31', 'Solar', 10, 1, 'Cut water use to 4 L per litre of beer');
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T8', 'Constraint (reject)', 'Org 1 record pointing to org 2''s goal', 'Error 1452',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1452, 'PASS', 'FAIL'));
    END;

    #T9 - negative population, CHECK error 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO COMMUNITY (Community_ID, Name, Population, Impact, Type, Assessment_Date) VALUES (99, 'Test Community', -5, 'Positive', 'Urban', '2026-01-01');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T9', 'Constraint (reject)', 'Community with population -5', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T10 - recycled content over 100%, 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_PACKAGING_PRODUCT(999, 'Test product', 1, 150, NULL, NULL, 'Recyclable');
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T10', 'Constraint (reject)', 'Product with 150% recycled content', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T11 - negative operating hours, 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO EQUIPMENT (Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
        VALUES (2001, -1, 500, '2026-01-01', 'SM-80', 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T11', 'Constraint (reject)', 'Equipment with -1 operating hours', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T12 - service interval of 0 (has to be > 0), 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO EQUIPMENT (Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
        VALUES (2001, 100, 0, '2026-01-01', 'SM-80', 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T12', 'Constraint (reject)', 'Equipment with a service interval of 0', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T13 - record with a negative quantity, 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_ENERGY_RECORD(9001, '2026-10-31', 'Solar', -10, 1, NULL);
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T13', 'Constraint (reject)', 'Record with quantity -10', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T14 - product with a negative quantity, 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_MATERIAL_PRODUCT(999, 'Test product', -50, 0, NULL, NULL, 'Steel');
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T14', 'Constraint (reject)', 'Product with quantity -50', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T15 - transport distance of -100, 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO TRANSPORT_METHOD (Transport_ID, Type, Fuel_Type, Distance, Weight, Emission_Factor, Organization_ID)
        VALUES (999, 'Truck freight', 'Diesel', -100, 5, 0.129, 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T15', 'Constraint (reject)', 'Transport method with distance -100', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T16 - month 13 day 45 isn't a real date, 1292
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO SUGGESTION (Suggestion_ID, Description, Category, Difficulty, Trade_Offs, Estimated_Effects, Suggestion_Date)
        VALUES (99, 'Test suggestion', 'Energy', 'Easy', 'None', 'None', '2026-13-45');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T16', 'Constraint (reject)', 'Suggestion dated 2026-13-45', 'Error 1292',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1292, 'PASS', 'FAIL'));
    END;

    #T17 - delete community 1 while organizations still use it, 1451
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        DELETE FROM COMMUNITY WHERE Community_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T17', 'Constraint (reject)', 'Delete community 1 while organizations use it', 'Error 1451',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 1451, 'PASS', 'FAIL'));
    END;

    #UNIQUE - two organizations (or two suppliers) can't have the same email or phone number
    #the new row gets an ID that isn't used, so the only thing that can clash is the email or phone
    #we also check the error names the right column, not just that it's a 1062

    #T18 - new org using org 1's email (megan.doyle@prairieloaf.ca), 1062
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number) VALUES (99, 'Test Org', 'megan.doyle@prairieloaf.ca', '403-555-0199');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T18', 'Constraint (reject)', 'New organization with the same email as org 1', 'Error 1062 on Contact_Email',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, IF(msg LIKE '%Contact_Email%', ' on Contact_Email', ''))),
                IF(err = 1062 AND msg LIKE '%Contact_Email%', 'PASS', 'FAIL'));
    END;

    #T19 - new org using org 1's phone number (403-555-0121), 1062
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number) VALUES (99, 'Test Org', 'test@testorg.ca', '403-555-0121');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T19', 'Constraint (reject)', 'New organization with the same phone number as org 1', 'Error 1062 on Contact_Number',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, IF(msg LIKE '%Contact_Number%', ' on Contact_Number', ''))),
                IF(err = 1062 AND msg LIKE '%Contact_Number%', 'PASS', 'FAIL'));
    END;

    #T20 - new supplier using supplier 1's email (orders@foothillsgrain.ca), 1062
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        INSERT INTO SUPPLIER (Supplier_ID, Name, Email, Phone_Number) VALUES (99, 'Test Supplier', 'orders@foothillsgrain.ca', '403-555-0198');
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T20', 'Constraint (reject)', 'New supplier with the same email as supplier 1', 'Error 1062 on Email',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, IF(msg LIKE '%.Email%', ' on Email', ''))),
                IF(err = 1062 AND msg LIKE '%.Email%', 'PASS', 'FAIL'));
    END;

    #T21 - updating supplier 2's phone to supplier 1's number (403-555-0116), UNIQUE should block updates too
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        UPDATE SUPPLIER SET Phone_Number = '403-555-0116' WHERE Supplier_ID = 2;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T21', 'Constraint (reject)', 'Change supplier 2''s phone to supplier 1''s number', 'Error 1062 on Phone_Number',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, IF(msg LIKE '%Phone_Number%', ' on Phone_Number', ''))),
                IF(err = 1062 AND msg LIKE '%Phone_Number%', 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #CONSTRAINTS - valid data that should go in with no error
    #check there was no error and that the row is actually there
    #----------------------------------------------------------------------------------------------------------------

    #T22 - name with exactly 100 characters should be fine
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number) VALUES (99, REPEAT('A', 100), 'test@testorg.ca', '403-555-0199');
        SELECT COUNT(*) INTO cnt FROM ORGANIZATION WHERE Organization_ID = 99 AND CHAR_LENGTH(Name) = 100;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T22', 'Constraint (accept)', 'Organization name exactly 100 characters long', 'Accepted',
                IF(err = 0, IF(cnt = 1, 'Accepted', 'Row not found'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T23 - only the required columns filled in, the rest can be NULL
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number) VALUES (99, 'Minimal Org', 'test@testorg.ca', '403-555-0199');
        SELECT COUNT(*) INTO cnt FROM ORGANIZATION WHERE Organization_ID = 99 AND Street IS NULL AND City IS NULL AND Community_ID IS NULL;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T23', 'Constraint (accept)', 'Organization with only the required columns', 'Accepted',
                IF(err = 0, IF(cnt = 1, 'Accepted', 'Row not found'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T24 - 0% and 100% recycled content are both allowed (deleted after)
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_PACKAGING_PRODUCT(998, 'Test product 0%', 1, 0, NULL, NULL, 'Recyclable');
        CALL INSERT_PACKAGING_PRODUCT(999, 'Test product 100%', 1, 100, NULL, NULL, 'Recyclable');
        SELECT COUNT(*) INTO cnt FROM PRODUCT WHERE Product_ID IN (998, 999);
        DELETE FROM PRODUCT WHERE Product_ID IN (998, 999); #clean up
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T24', 'Constraint (accept)', 'Products with 0% and 100% recycled content', 'Accepted (2 rows)',
                IF(err = 0, CONCAT('Accepted (', cnt, ' rows)'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 2, 'PASS', 'FAIL'));
    END;

    #T25 - population of 0 is allowed
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO COMMUNITY (Community_ID, Name, Population, Impact, Type, Assessment_Date) VALUES (99, 'Test Community', 0, 'Positive', 'Urban', '2026-01-01');
        SELECT COUNT(*) INTO cnt FROM COMMUNITY WHERE Community_ID = 99;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T25', 'Constraint (accept)', 'Community with population 0', 'Accepted',
                IF(err = 0, IF(cnt = 1, 'Accepted', 'Row not found'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T26 - 0 operating hours and a service interval of 1 are allowed
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO EQUIPMENT (Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
        VALUES (2001, 0, 1, '2026-01-01', 'SM-80', 1);
        SELECT COUNT(*) INTO cnt FROM EQUIPMENT WHERE Equipment_Number = 2001 AND Organization_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T26', 'Constraint (accept)', 'Equipment with 0 hours and service interval 1', 'Accepted',
                IF(err = 0, IF(cnt = 1, 'Accepted', 'Row not found'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T27 - equipment 1001 already belongs to org 1, org 2 can use the same number since the key is (number, org)
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO EQUIPMENT (Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
        VALUES (1001, 500, 250, '2026-01-01', 'SM-80', 2);
        SELECT COUNT(*) INTO cnt FROM EQUIPMENT WHERE Equipment_Number = 1001;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T27', 'Constraint (accept)', 'Equipment number 1001 used by orgs 1 and 2', 'Accepted (2 rows)',
                IF(err = 0, CONCAT('Accepted (', cnt, ' rows)'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 2, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #WEAK ENTITIES - deleting the strong entity should delete them too
    #----------------------------------------------------------------------------------------------------------------

    #T28 - delete org 7, its equipment, certifications, goal, records, repairs and waste avoided should all go
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT (SELECT COUNT(*) FROM EQUIPMENT WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM CERTIFICATIONS WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM SUSTAINABILITY_GOAL WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM RECORD WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM WATER WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM WASTE WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM EMISSIONS WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM ENERGY WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM REPAIRS WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM WASTE_AVOIDED WHERE Organization_ID = 7)
        INTO before_cnt;
        DELETE FROM ORGANIZATION WHERE Organization_ID = 7;
        SELECT (SELECT COUNT(*) FROM EQUIPMENT WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM CERTIFICATIONS WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM SUSTAINABILITY_GOAL WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM RECORD WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM WATER WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM WASTE WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM EMISSIONS WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM ENERGY WHERE Organization_ID = 7)
             + (SELECT COUNT(*) FROM REPAIRS WHERE Organization_ID = 7) + (SELECT COUNT(*) FROM WASTE_AVOIDED WHERE Organization_ID = 7)
        INTO after_cnt;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T28', 'Structure', 'Delete org 7, its weak entities are removed', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #T29 - delete org 2, its rows go but the products should stay (they're only linked through the goal)
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE products_before INT DEFAULT 0;
        DECLARE products_after INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT (SELECT COUNT(*) FROM EQUIPMENT WHERE Organization_ID = 2) + (SELECT COUNT(*) FROM CERTIFICATIONS WHERE Organization_ID = 2)
             + (SELECT COUNT(*) FROM SUSTAINABILITY_GOAL WHERE Organization_ID = 2) + (SELECT COUNT(*) FROM RECORD WHERE Organization_ID = 2)
             + (SELECT COUNT(*) FROM REPAIRS WHERE Organization_ID = 2) + (SELECT COUNT(*) FROM WASTE_AVOIDED WHERE Organization_ID = 2)
             + (SELECT COUNT(*) FROM TRANSPORT_METHOD WHERE Organization_ID = 2)
        INTO before_cnt;
        SELECT COUNT(*) INTO products_before FROM PRODUCT;
        DELETE FROM ORGANIZATION WHERE Organization_ID = 2;
        SELECT (SELECT COUNT(*) FROM EQUIPMENT WHERE Organization_ID = 2) + (SELECT COUNT(*) FROM CERTIFICATIONS WHERE Organization_ID = 2)
             + (SELECT COUNT(*) FROM SUSTAINABILITY_GOAL WHERE Organization_ID = 2) + (SELECT COUNT(*) FROM RECORD WHERE Organization_ID = 2)
             + (SELECT COUNT(*) FROM REPAIRS WHERE Organization_ID = 2) + (SELECT COUNT(*) FROM WASTE_AVOIDED WHERE Organization_ID = 2)
             + (SELECT COUNT(*) FROM TRANSPORT_METHOD WHERE Organization_ID = 2)
        INTO after_cnt;
        SELECT COUNT(*) INTO products_after FROM PRODUCT;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T29', 'Structure', 'Delete org 2, its rows go and its products stay', '0 left, products kept',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left, products ', products_before, ' -> ', products_after), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0 AND products_after = products_before, 'PASS', 'FAIL'));
    END;

    #T30 - delete repair 106, its WASTE_AVOIDED rows should go
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT COUNT(*) INTO before_cnt FROM WASTE_AVOIDED WHERE Repair_Number = 106 AND Organization_ID = 7;
        DELETE FROM REPAIRS WHERE Repair_Number = 106 AND Organization_ID = 7;
        SELECT COUNT(*) INTO after_cnt FROM WASTE_AVOIDED WHERE Repair_Number = 106 AND Organization_ID = 7;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T30', 'Structure', 'Delete repair 106, its WASTE_AVOIDED rows go', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #T31 - delete facility 1, its accepted materials should go
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT COUNT(*) INTO before_cnt FROM FACILITY_ACCEPTED_MATERIALS WHERE Facility_ID = 1;
        DELETE FROM FACILITY WHERE Facility_ID = 1;
        SELECT COUNT(*) INTO after_cnt FROM FACILITY_ACCEPTED_MATERIALS WHERE Facility_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T31', 'Structure', 'Delete facility 1, its accepted materials go', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #T32 - delete org 5, its transport methods are linked to its goal and should still get deleted
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE org_transport INT DEFAULT 0;
        DECLARE total_before INT DEFAULT 0;
        DECLARE total_after INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT COUNT(*) INTO org_transport FROM TRANSPORT_METHOD WHERE Organization_ID = 5;
        SELECT COUNT(*) INTO total_before FROM TRANSPORT_METHOD;
        DELETE FROM ORGANIZATION WHERE Organization_ID = 5;
        SELECT COUNT(*) INTO total_after FROM TRANSPORT_METHOD; #anything from org 5 still here got left behind
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T32', 'Structure', 'Delete org 5, its transport methods go too', '0 left',
                IF(err = 0, CONCAT(org_transport, ' before, ', org_transport - (total_before - total_after), ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND org_transport > 0 AND total_before - total_after = org_transport, 'PASS', 'FAIL'));
    END;

    #T33 - delete a goal, the transport method should lose the goal but stay with org 1
    #add a test goal and a transport method for org 1 first, then delete the goal
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE org_after INT DEFAULT NULL;
        DECLARE goal_after VARCHAR(255) DEFAULT NULL;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number, Street, City, Postal_Code, Country, Community_ID) VALUES (16, 'Test Organization', 'test@anemail.com', '000-000-0000', NULL, NULL, NULL, NULL, 9);
        INSERT INTO SUSTAINABILITY_GOAL (End_Goal, Baseline, Target_Date, Status, Organization_ID) VALUES ('Test goal', 'Test baseline', '2027-12-31', 'In Progress', 16);
        INSERT INTO TRANSPORT_METHOD (Transport_ID, Type, Fuel_Type, Distance, Weight, Emission_Factor, Organization_ID, End_Goal)
        VALUES (998, 'Van delivery', 'Electric', 10, 1, 0.01759, 16, 'Test goal');
        DELETE FROM SUSTAINABILITY_GOAL WHERE Organization_ID = 16 AND End_Goal = 'Test goal';
        SELECT Organization_ID, End_Goal INTO org_after, goal_after FROM TRANSPORT_METHOD WHERE Transport_ID = 998;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T33', 'Structure', 'Delete a goal, transport method keeps org 16', 'Organization 16, no goal',
                IF(err = 0, CONCAT('Organization ', IFNULL(org_after, 'NULL'), ', ', IF(goal_after IS NULL, 'no goal', 'goal kept')), CONCAT('Error ', err)),
                IF(err = 0 AND org_after = 16 AND goal_after IS NULL, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #SUBCLASSES - deleting the superclass should delete the subclass rows
    #(the DELETING_ triggers don't stop these because MySQL doesn't fire triggers on cascade deletes)
    #----------------------------------------------------------------------------------------------------------------

    #T34 - delete one water, waste, emissions and energy record, the subclass rows should go
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        #for org 1: record 7 is water, 9 is waste, 13 is emissions and 5 is energy
        SELECT (SELECT COUNT(*) FROM WATER WHERE Record_Number = 7 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM WASTE WHERE Record_Number = 9 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM EMISSIONS WHERE Record_Number = 13 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM ENERGY WHERE Record_Number = 5 AND Organization_ID = 1)
        INTO before_cnt;
        DELETE FROM RECORD WHERE Organization_ID = 1 AND Record_Number IN (5, 7, 9, 13);
        SELECT (SELECT COUNT(*) FROM WATER WHERE Record_Number = 7 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM WASTE WHERE Record_Number = 9 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM EMISSIONS WHERE Record_Number = 13 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM ENERGY WHERE Record_Number = 5 AND Organization_ID = 1)
        INTO after_cnt;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T34', 'Structure', 'Delete a water, waste, emissions and energy record, subclass rows go', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt = 4 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #T35 - delete product 46, its PACKAGING row should go
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT COUNT(*) INTO before_cnt FROM PACKAGING WHERE Product_ID = 46;
        DELETE FROM PRODUCT WHERE Product_ID = 46;
        SELECT COUNT(*) INTO after_cnt FROM PACKAGING WHERE Product_ID = 46;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T35', 'Structure', 'Delete product 46, its PACKAGING row goes', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #T36 - delete product 1, its MATERIALS rows should go
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT COUNT(*) INTO before_cnt FROM MATERIALS WHERE Product_ID = 1;
        DELETE FROM PRODUCT WHERE Product_ID = 1;
        SELECT COUNT(*) INTO after_cnt FROM MATERIALS WHERE Product_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T36', 'Structure', 'Delete product 1, its MATERIALS rows go', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #TOTAL SPECIALIZATION - every RECORD and PRODUCT has to be in a subclass
    #----------------------------------------------------------------------------------------------------------------

    #T37 - check every record is in one of the subclasses
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM RECORD r
        WHERE NOT EXISTS (SELECT 1 FROM WATER x WHERE x.Record_Number = r.Record_Number AND x.Organization_ID = r.Organization_ID)
          AND NOT EXISTS (SELECT 1 FROM WASTE x WHERE x.Record_Number = r.Record_Number AND x.Organization_ID = r.Organization_ID)
          AND NOT EXISTS (SELECT 1 FROM EMISSIONS x WHERE x.Record_Number = r.Record_Number AND x.Organization_ID = r.Organization_ID)
          AND NOT EXISTS (SELECT 1 FROM ENERGY x WHERE x.Record_Number = r.Record_Number AND x.Organization_ID = r.Organization_ID);
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T37', 'Structure', 'Every record is in a subclass', '0 without a subclass',
                CONCAT(cnt, ' without a subclass'), IF(cnt = 0, 'PASS', 'FAIL'));
    END;

    #T38 - check every product is packaging or a material
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM PRODUCT p
        WHERE NOT EXISTS (SELECT 1 FROM PACKAGING x WHERE x.Product_ID = p.Product_ID)
          AND NOT EXISTS (SELECT 1 FROM MATERIALS x WHERE x.Product_ID = p.Product_ID);
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T38', 'Structure', 'Every product is packaging or a material', '0 without a subclass',
                CONCAT(cnt, ' without a subclass'), IF(cnt = 0, 'PASS', 'FAIL'));
    END;

    #T39 - inserting straight into RECORD (not with the procedure) should be blocked
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        INSERT INTO RECORD (Record_Number, Date_Recorded, Type, Quantity, Organization_ID) VALUES (9001, '2026-10-31', 'Solar', 10, 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T39', 'Structure', 'Insert into RECORD directly', 'Error 1644: Total specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Total specialization%', 'PASS', 'FAIL'));
    END;

    #T40 - inserting straight into WATER should be blocked too
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        INSERT INTO WATER (Record_Number, Quantity_Recycled, Water_Usage, Organization_ID) VALUES (9001, 0, 'Cleaning', 1);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T40', 'Structure', 'Insert into WATER directly', 'Error 1644: Total specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Total specialization%', 'PASS', 'FAIL'));
    END;

    #T41 - inserting straight into PRODUCT should be blocked
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        INSERT INTO PRODUCT (Product_ID, Type, Quantity, Recycled_Content) VALUES (999, 'Test product', 1, 50);
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T41', 'Structure', 'Insert into PRODUCT directly', 'Error 1644: Total specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Total specialization%', 'PASS', 'FAIL'));
    END;

    #T42 - deleting only the WATER row would leave record 7 with no subclass, should be blocked
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        DELETE FROM WATER WHERE Record_Number = 7 AND Organization_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T42', 'Structure', 'Delete only the WATER row of record 7', 'Error 1644: Attempted subclass deletion',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Attempted subclass deletion%', 'PASS', 'FAIL'));
    END;

    #T43 - product 46 is only packaging, deleting its PACKAGING row should be blocked
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        DELETE FROM PACKAGING WHERE Product_ID = 46;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T43', 'Structure', 'Delete the PACKAGING row of product 46 (its only subclass)', 'Error 1644: Total specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Total specialization%', 'PASS', 'FAIL'));
    END;

    #T44 - product 1 has 2 materials, taking one away should be allowed since it's still a material
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        DELETE FROM MATERIALS WHERE Product_ID = 1 AND Manufacturing_Material = 'Sea salt';
        SELECT COUNT(*) INTO cnt FROM MATERIALS WHERE Product_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T44', 'Structure', 'Remove 1 of product 1''s 2 materials', 'Accepted, 1 material left',
                IF(err = 0, CONCAT('Accepted, ', cnt, ' material left'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T45 - changing a PACKAGING row's Product_ID should be blocked
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        UPDATE PACKAGING SET Product_ID = 1 WHERE Product_ID = 46;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T45', 'Structure', 'Change the Product_ID of a PACKAGING row', 'Error 1644: Total specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Total specialization%', 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #DISJOINT - a record can only be one of water, waste, emissions or energy
    #----------------------------------------------------------------------------------------------------------------

    #T46 - check no record is in two subclasses
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM (
            SELECT Record_Number, Organization_ID FROM (
                SELECT Record_Number, Organization_ID FROM WATER
                UNION ALL SELECT Record_Number, Organization_ID FROM WASTE
                UNION ALL SELECT Record_Number, Organization_ID FROM EMISSIONS
                UNION ALL SELECT Record_Number, Organization_ID FROM ENERGY) all_subclasses
            GROUP BY Record_Number, Organization_ID
            HAVING COUNT(*) > 1) in_two_or_more;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T46', 'Structure', 'No record is in two subclasses', '0 records',
                CONCAT(cnt, ' records'), IF(cnt = 0, 'PASS', 'FAIL'));
    END;

    #T47 - record 9 of org 1 is waste, adding it to EMISSIONS should be blocked
    #flag set by hand again so only the disjoint trigger can stop it
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        SET @insertWithProcedure = 1;
        INSERT INTO EMISSIONS (Record_Number, Organization_ID) VALUES (9, 1);
        SET @insertWithProcedure = NULL;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T47', 'Structure', 'Add waste record 9 to EMISSIONS as well', 'Error 1644: Disjoint specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Disjoint specialization%', 'PASS', 'FAIL'));
    END;

    #T48 - moving energy record 5 onto record 7 (a water record) should be blocked
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE msg VARCHAR(255) DEFAULT '';
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO, msg = MESSAGE_TEXT;
        START TRANSACTION;
        UPDATE ENERGY SET Record_Number = 7 WHERE Record_Number = 5 AND Organization_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T48', 'Structure', 'Move an ENERGY row onto a water record', 'Error 1644: Disjoint specialization violation',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ': ', LEFT(msg, 40))), IF(err = 1644 AND msg LIKE 'Disjoint specialization%', 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #OVERLAPPING - a product can be packaging and a material at the same time
    #----------------------------------------------------------------------------------------------------------------

    #T49 - new product 900 added as both packaging and a material (deleted after)
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_PACKAGING_MATERIAL_PRODUCT(900, 'Test glass bottle', 10, 50, NULL, NULL, 'Recycled glass', 'Recyclable');
        SELECT COUNT(*) INTO cnt FROM PACKAGING p JOIN MATERIALS m ON m.Product_ID = p.Product_ID WHERE p.Product_ID = 900;
        DELETE FROM PRODUCT WHERE Product_ID = 900; #clean up, cascades to PACKAGING and MATERIALS
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T49', 'Structure', 'New product 900 as packaging and a material', 'Accepted, in both',
                IF(err = 0, IF(cnt > 0, 'Accepted, in both', 'Not in both'), CONCAT('Error ', err)), IF(err = 0 AND cnt > 0, 'PASS', 'FAIL'));
    END;

    #T50 - product 46 is packaging, giving it a material too should work (removed after)
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_MATERIAL_PRODUCT(46, 'Kraft paper bread bag', 144000, 60, NULL, NULL, 'Kraft paper');
        SELECT COUNT(*) INTO cnt FROM PACKAGING p JOIN MATERIALS m ON m.Product_ID = p.Product_ID WHERE p.Product_ID = 46;
        DELETE FROM MATERIALS WHERE Product_ID = 46 AND Manufacturing_Material = 'Kraft paper'; #clean up, allowed because it's still packaging
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T50', 'Structure', 'Packaging product 46 also given a material', 'Accepted, in both',
                IF(err = 0, IF(cnt > 0, 'Accepted, in both', 'Not in both'), CONCAT('Error ', err)), IF(err = 0 AND cnt > 0, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #INSERT, UPDATE AND DELETE
    #----------------------------------------------------------------------------------------------------------------

    #T51 - insert a new organization with every column filled
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        INSERT INTO ORGANIZATION (Organization_ID, Name, Contact_Email, Contact_Number, Street, City, Postal_Code, Country, Community_ID)
        VALUES (16, 'Test Organization', 'test@testorg.ca', '403-555-0199', '100 Test St SW', 'Calgary', 'T2P 1A1', 'Canada', 1);
        SELECT COUNT(*) INTO cnt FROM ORGANIZATION WHERE Organization_ID = 16 AND Name = 'Test Organization' AND City = 'Calgary' AND Community_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T51', 'INSERT', 'Insert organization 16', '1 row inserted',
                IF(err = 0, CONCAT(cnt, ' row inserted'), CONCAT('Error ', err)), IF(err = 0 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T52 - insert a water record with INSERT_WATER_RECORD, it should only be in RECORD and WATER (deleted after)
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE in_water INT DEFAULT 0;
        DECLARE in_others INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_WATER_RECORD(9001, '2026-10-31', 'Municipal water', 1200, 1, NULL, 150, 'Production');
        SELECT COUNT(*) INTO in_water FROM RECORD r JOIN WATER w ON w.Record_Number = r.Record_Number AND w.Organization_ID = r.Organization_ID
        WHERE r.Record_Number = 9001 AND r.Organization_ID = 1;
        SELECT (SELECT COUNT(*) FROM WASTE WHERE Record_Number = 9001 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM EMISSIONS WHERE Record_Number = 9001 AND Organization_ID = 1)
             + (SELECT COUNT(*) FROM ENERGY WHERE Record_Number = 9001 AND Organization_ID = 1)
        INTO in_others;
        DELETE FROM RECORD WHERE Record_Number = 9001 AND Organization_ID = 1; #clean up
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T52', 'INSERT', 'Insert water record 9001 with INSERT_WATER_RECORD', '1 water record, 0 elsewhere',
                IF(err = 0, CONCAT(in_water, ' water record, ', in_others, ' elsewhere'), CONCAT('Error ', err)),
                IF(err = 0 AND in_water = 1 AND in_others = 0, 'PASS', 'FAIL'));
    END;

    #T53 - waste record with no disposal method, the procedure should fail and not leave the RECORD row behind
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        CALL INSERT_WASTE_RECORD(9002, '2026-10-31', 'Food waste', 50, 1, NULL, NULL);
        SELECT COUNT(*) INTO cnt FROM RECORD WHERE Record_Number = 9002 AND Organization_ID = 1;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T53', 'INSERT', 'INSERT_WASTE_RECORD with no disposal method', 'Error 1048, 0 rows left',
                IF(err = 0, 'Accepted', CONCAT('Error ', err, ', ', cnt, ' rows left')), IF(err = 1048 AND cnt = 0, 'PASS', 'FAIL'));
    END;

    #T54 - update org 1's email
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE changed INT DEFAULT 0;
        DECLARE cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        UPDATE ORGANIZATION SET Contact_Email = 'info@prairieloaf.ca' WHERE Organization_ID = 1;
        SET changed = ROW_COUNT();
        SELECT COUNT(*) INTO cnt FROM ORGANIZATION WHERE Organization_ID = 1 AND Contact_Email = 'info@prairieloaf.ca';
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T54', 'UPDATE', 'Update org 1''s contact email', '1 row changed',
                IF(err = 0, CONCAT(changed, ' row changed'), CONCAT('Error ', err)), IF(err = 0 AND changed = 1 AND cnt = 1, 'PASS', 'FAIL'));
    END;

    #T55 - update that breaks a CHECK (-50 hours), 3819
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        UPDATE EQUIPMENT SET Operating_Hours = -50 WHERE Equipment_Number = 1001 AND Organization_ID = 1;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T55', 'UPDATE', 'Update equipment 1001 to -50 hours', 'Error 3819',
                IF(err = 0, 'Accepted', CONCAT('Error ', err)), IF(err = 3819, 'PASS', 'FAIL'));
    END;

    #T56 - delete suggestion 1, its links in ORGANIZATION_SUGGESTION go too
    BEGIN
        DECLARE err INT DEFAULT 0;
        DECLARE before_cnt INT DEFAULT 0;
        DECLARE after_cnt INT DEFAULT 0;
        DECLARE CONTINUE HANDLER FOR SQLEXCEPTION GET DIAGNOSTICS CONDITION 1 err = MYSQL_ERRNO;
        START TRANSACTION;
        SELECT (SELECT COUNT(*) FROM SUGGESTION WHERE Suggestion_ID = 1) + (SELECT COUNT(*) FROM ORGANIZATION_SUGGESTION WHERE Suggestion_ID = 1)
        INTO before_cnt;
        DELETE FROM SUGGESTION WHERE Suggestion_ID = 1;
        SELECT (SELECT COUNT(*) FROM SUGGESTION WHERE Suggestion_ID = 1) + (SELECT COUNT(*) FROM ORGANIZATION_SUGGESTION WHERE Suggestion_ID = 1)
        INTO after_cnt;
        ROLLBACK;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T56', 'DELETE', 'Delete suggestion 1 and its links', '0 left',
                IF(err = 0, CONCAT(before_cnt, ' before, ', after_cnt, ' left'), CONCAT('Error ', err)),
                IF(err = 0 AND before_cnt > 0 AND after_cnt = 0, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #SELECT QUERIES - the expected numbers come from SustainaValues.sql
    #----------------------------------------------------------------------------------------------------------------

    #T57 - should be 15 organizations
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM ORGANIZATION;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T57', 'SELECT', 'Number of organizations', '15', CAST(cnt AS CHAR), IF(cnt = 15, 'PASS', 'FAIL'));
    END;

    #T58 - communities over 10,000 people with a positive impact, should be 5
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM COMMUNITY WHERE Population > 10000 AND Impact = 'Positive';
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T58', 'SELECT', 'Communities over 10,000 people with positive impact', '5 rows', CONCAT(cnt, ' rows'), IF(cnt = 5, 'PASS', 'FAIL'));
    END;

    #T59 - org 7 uses 3 different transport types
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(DISTINCT Type) INTO cnt FROM TRANSPORT_METHOD WHERE Organization_ID = 7;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T59', 'SELECT', 'Transport types used by org 7', '3', CAST(cnt AS CHAR), IF(cnt = 3, 'PASS', 'FAIL'));
    END;

    #T60 - orgs with average emissions over 5000, should be 8
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM (
            SELECT RECORD.Organization_ID
            FROM RECORD
            INNER JOIN EMISSIONS ON RECORD.Record_Number = EMISSIONS.Record_Number AND RECORD.Organization_ID = EMISSIONS.Organization_ID
            GROUP BY RECORD.Organization_ID
            HAVING AVG(RECORD.Quantity) > 5000) high_emitters;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T60', 'SELECT', 'Orgs with average emissions over 5000', '8 rows', CONCAT(cnt, ' rows'), IF(cnt = 8, 'PASS', 'FAIL'));
    END;

    #T61 - every org has a community so the inner join gives 15
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        SELECT COUNT(*) INTO cnt FROM COMMUNITY INNER JOIN ORGANIZATION ON ORGANIZATION.Community_ID = COMMUNITY.Community_ID;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T61', 'SELECT', 'Organizations joined with their communities', '15 rows', CONCAT(cnt, ' rows'), IF(cnt = 15, 'PASS', 'FAIL'));
    END;

    #T62 - orgs 1 and 14 are the only ones with no certifications
    BEGIN
        DECLARE cnt INT DEFAULT 0;
        DECLARE ids VARCHAR(50) DEFAULT '';
        SELECT COUNT(*), IFNULL(GROUP_CONCAT(ORGANIZATION.Organization_ID ORDER BY ORGANIZATION.Organization_ID), '') INTO cnt, ids
        FROM ORGANIZATION
        LEFT JOIN CERTIFICATIONS ON CERTIFICATIONS.Organization_ID = ORGANIZATION.Organization_ID
        WHERE CERTIFICATIONS.Organization_ID IS NULL;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T62', 'SELECT', 'Organizations with no certifications', 'Organizations 1,14', CONCAT('Organizations ', ids),
                IF(cnt = 2 AND ids = '1,14', 'PASS', 'FAIL'));
    END;

    #T63 - equipment 1022 has the most hours (88500)
    BEGIN
        DECLARE eq INT DEFAULT 0;
        DECLARE hrs DECIMAL(10,2) DEFAULT 0;
        SELECT Equipment_Number, Operating_Hours INTO eq, hrs FROM EQUIPMENT ORDER BY Operating_Hours DESC LIMIT 1;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T63', 'SELECT', 'Equipment with the most operating hours', 'Equipment 1022, 88500.00 h',
                CONCAT('Equipment ', eq, ', ', hrs, ' h'), IF(eq = 1022 AND hrs = 88500, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #CHECK NOTHING CHANGED
    #----------------------------------------------------------------------------------------------------------------

    #T64 - row counts should be the same as at the start
    BEGIN
        DECLARE end_counts TEXT;
        SET @insertWithProcedure = NULL;
        SELECT CONCAT_WS(',',
            (SELECT COUNT(*) FROM COMMUNITY), (SELECT COUNT(*) FROM ORGANIZATION), (SELECT COUNT(*) FROM EQUIPMENT_INFO),
            (SELECT COUNT(*) FROM EQUIPMENT), (SELECT COUNT(*) FROM CERTIFICATIONS), (SELECT COUNT(*) FROM SUPPLIER),
            (SELECT COUNT(*) FROM ORGANIZATION_SUPPLIER), (SELECT COUNT(*) FROM SUSTAINABILITY_GOAL), (SELECT COUNT(*) FROM PRODUCT),
            (SELECT COUNT(*) FROM SUPPLIER_PRODUCT), (SELECT COUNT(*) FROM PACKAGING), (SELECT COUNT(*) FROM MATERIALS),
            (SELECT COUNT(*) FROM FACILITY), (SELECT COUNT(*) FROM FACILITY_ACCEPTED_MATERIALS), (SELECT COUNT(*) FROM ORGANIZATION_FACILITY),
            (SELECT COUNT(*) FROM SUGGESTION), (SELECT COUNT(*) FROM ORGANIZATION_SUGGESTION), (SELECT COUNT(*) FROM REPAIRS),
            (SELECT COUNT(*) FROM TRANSPORT_METHOD), (SELECT COUNT(*) FROM WASTE_AVOIDED), (SELECT COUNT(*) FROM RECORD),
            (SELECT COUNT(*) FROM WATER), (SELECT COUNT(*) FROM WASTE), (SELECT COUNT(*) FROM EMISSIONS), (SELECT COUNT(*) FROM ENERGY))
        INTO end_counts;
        INSERT INTO TEST_RESULTS (Test, Area, Description, Expected, Actual, Result)
        VALUES ('T64', 'Clean up', 'Row counts the same as before the tests', 'Same row counts',
                IF(end_counts = start_counts, 'Same row counts', 'Row counts changed'), IF(end_counts = start_counts, 'PASS', 'FAIL'));
    END;

    #----------------------------------------------------------------------------------------------------------------
    #SHOW THE RESULTS
    #----------------------------------------------------------------------------------------------------------------
    SELECT Test, Area, Description, Expected, Actual, Result FROM TEST_RESULTS ORDER BY Test_No;
    SELECT CONCAT(SUM(Result = 'PASS'), ' of ', COUNT(*), ' tests passed') AS Summary FROM TEST_RESULTS;
END //
DELIMITER ;

CALL RUN_SUSTAINA_TESTS();
