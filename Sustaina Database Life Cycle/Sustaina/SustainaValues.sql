INSERT INTO COMMUNITY(Community_ID, Name, Population, Impact, Type, Assessment_Date)
VALUES
    (1, 'Downtown Core', 41000, 'Positive', 'Urban', '2026-07-30'),
    (2, 'Eastfield', 9400, 'Negative', 'Residential', '2026-05-30'),
    (3, 'North Central', 32000, 'Positive', 'Urban', '2026-08-12'),
    (4, 'Gateway Industrial Park', 1200, 'Negative', 'Industrial', '2026-07-08'),
    (5, 'Valley View', 6800, 'Negative', 'Residential', '2026-09-18'),
    (6, 'Lacombe North', 4200, 'Neutral', 'Residential', '2026-04-14'),
    (7, 'Whyte Junction', 21000, 'Negative', 'Urban', '2026-02-10'),
    (8, 'Northside Heights', 12800, 'Positive', 'Residential', '2026-03-22'),
    (9, 'Mill Creek Flats', 15500, 'Positive', 'Urban', '2026-05-11'),
    (10, 'Maple Commons', 7600, 'Positive', 'Residential', '2026-08-25'),
    (11, 'Northgate Industrial', 1100, 'Negative', 'Industrial', '2026-01-19'),
    (12, 'Drumheller Valley', 8000, 'Positive', 'Rural', '2026-05-27'),
    (13, 'Sunset Ridge', 6900, 'Positive', 'Residential', '2026-09-08'),
    (14, 'Riverside Village', 18500, 'Positive', 'Urban', '2026-06-15'),
    (15, 'Lakeside Rural Area', 1500, 'Positive', 'Rural', '2026-09-18'),
    (16, 'Meadowbrook Farms', 900, 'Positive', 'Rural', '2026-04-14'),
    (17, 'Silver Lake Estates', 9800, 'Neutral', 'Residential', '2026-01-19');

INSERT INTO ORGANIZATION(Organization_ID, Name, Contact_Email, Contact_Number, Street, City, Postal_Code, Country, Community_ID)
VALUES
    (1, 'Prairie Loaf Bakery', 'megan.doyle@prairieloaf.ca', '403-555-0121', '1420 17 Ave SW', 'Calgary', 'T2T 0C8', 'Canada', 1),
    (2, 'Bow River Brewing Co.', 'daniel.okafor@bowriverbrewing.ca', '403-555-0150', '3305 Ogden Rd SE', 'Calgary', 'T2G 4N5', 'Canada', 2),
    (3, 'Northline Apparel', 'priya.raman@northlineapparel.ca', '780-555-0162', '10220 104 Ave NW', 'Edmonton', 'T5J 0H6', 'Canada', 3),
    (4, 'Chinook Print & Pack', 'luis.herrera@chinookprintpack.ca', '403-555-0172', '7428 49 Ave', 'Red Deer', 'T4P 1M2', 'Canada', 4),
    (5, 'Rocky Ridge Furniture', 'hannah.lee@rockyridgefurniture.ca', '403-555-0105', '1200 Railway Ave', 'Canmore', 'T1W 1P4', 'Canada', 5),
    (6, 'Aspen Valley Dairy', 'sofia.martins@aspenvalleydairy.ca', '403-555-0158', '5203 Industrial Rd', 'Lacombe', 'T4L 1V9', 'Canada', 6),
    (7, 'Parkland Coffee Roasters', 'kwame.asante@parklandcoffee.ca', '780-555-0149', '10612 82 Ave NW', 'Edmonton', 'T6E 2R8', 'Canada', 7),
    (8, 'Oldman River Market', 'grace.nakamura@oldmanrivermarket.ca', '403-555-0183', '425 13 St N', 'Lethbridge', 'T1H 2R8', 'Canada', 8),
    (9, 'Sundance Bistro Group', 'marco.bellini@sundancebistro.ca', '403-555-0132', '815 1 St SW', 'Calgary', 'T2P 1N3', 'Canada', 1),
    (10, 'Ironwood Metal Works', 'ahmed.rahman@ironwoodmetal.ca', '403-555-0148', '5520 44 St SE', 'Calgary', 'T2C 4B6', 'Canada', 2),
    (11, 'Circuit Renew Electronics', 'chloe.tremblay@circuitrenew.ca', '780-555-0152', '9910 63 Ave NW', 'Edmonton', 'T6E 0G2', 'Canada', 9),
    (12, 'Wildrose Naturals', 'amara.okeke@wildrosenaturals.ca', '403-555-0155', '2316 Centre St NE', 'Calgary', 'T2E 2T5', 'Canada', 10),
    (13, 'Peace Country Plastics', 'ryan.kowalski@peacecountryplastics.ca', '780-555-0157', '11202 89 Ave', 'Grande Prairie', 'T8V 5E3', 'Canada', 11),
    (14, 'Badlands Pottery Co.', 'ellen.whitehorse@badlandspottery.ca', '403-555-0154', '62 Railway Ave E', 'Drumheller', 'T0J 0Y4', 'Canada', 12),
    (15, 'Kananaskis Outdoor Gear', 'ben.fischer@kananaskisgear.ca', '403-555-0117', '205 1 St W', 'Cochrane', 'T4C 1A5', 'Canada', 13);

INSERT INTO CERTIFICATIONS(Certification, Organization_ID)
VALUES
    ('B Corp', 2), ('ISO 14001', 2),
    ('Fair Trade Certified', 3), ('OEKO-TEX Standard 100', 3),
    ('FSC Chain of Custody', 4), ('ISO 14001', 4),
    ('FSC Chain of Custody', 5),
    ('Canada Organic', 6), ('SQF Food Safety', 6),
    ('B Corp', 7), ('Canada Organic', 7), ('Fair Trade Certified', 7),
    ('LEED Silver', 8),
    ('LEAF Certified', 9), ('Ocean Wise', 9),
    ('ISO 14001', 10), ('ISO 9001', 10),
    ('ISO 14001', 11), ('R2v3', 11),
    ('COSMOS Organic', 12), ('Leaping Bunny', 12),
    ('ISO 9001', 13),
    ('B Corp', 15), ('bluesign', 15);

INSERT INTO SUSTAINABILITY_GOAL(End_Goal, Baseline, Target_Date, Status, Organization_ID)
VALUES
    ('Reduce landfill waste by 30%', '19600kg of landfill waste per year', '2027-06-30', 'In Progress', 1), ('Cut water use to 4 L per litre of beer', '6.5L of water per litre of beer', '2026-12-31', 'In Progress', 2), ('Use 60% recycled fabric', '20% of fabric that is recycled', '2027-12-31', 'In Progress', 3),
    ('Replace all plastic packaging with paper', '35% of packaging units that are plastic', '2026-01-31', 'Completed', 4), ('Reduce shipping emissions by 25%', '2020kg CO2e from shipping per year', '2026-09-30', 'In Progress', 5), ('Switch all milk bottles to returnable glass', '60% of milk bottles that are returnable', '2025-12-31', 'Completed', 6),
    ('Cut roaster natural gas use by 15%', '320000kWh of natural gas per year', '2027-03-31', 'In Progress', 7), ('Phase out foam meat trays', '8000 foam trays used per month', '2026-03-31', 'In Progress', 8), ('Divert 80% of waste from landfill', '50% of waste kept out of landfill', '2027-06-30', 'In Progress', 9),
    ('Cut grid electricity use by 15%', '1113000kWh of grid electricity per year', '2027-12-31', 'Not Started', 10), ('Send all e-waste to certified recyclers', '65% of e-waste and batteries sent to a certified recycler', '2026-01-31', 'Completed', 11), ('Use only organic plant oils', '30% of plant oils that are organic', '2026-09-30', 'In Progress', 12),
    ('Get 40% of electricity from wind', '10% of electricity from wind', '2026-12-31', 'In Progress', 13), ('Send no glaze waste to landfill', '30% of glaze waste handled as hazardous waste', '2025-06-30', 'Completed', 14), ('Avoid 500 kg of waste a year through repairs', '120kg of waste avoided through customer repairs per year', '2026-12-31', 'In Progress', 15);


INSERT INTO SUPPLIER(Supplier_ID, Name, Email, Phone_Number, Street, City, Postal_Code, Country)
VALUES
    (1, 'Foothills Grain Co.', 'orders@foothillsgrain.ca', '403-555-0116', '6020 30 St SE', 'Calgary', 'T2C 1R2', 'Canada'),
    (2, 'ReThread Textiles', 'sales@rethreadtextiles.ca', '604-555-0112', '1550 Powell St', 'Vancouver', 'V5L 1H1', 'Canada'),
    (3, 'Boreal Pulp & Paper', 'info@borealpulp.ca', '780-555-0105', '12850 156 St NW', 'Edmonton', 'T5V 1E9', 'Canada'),
    (4, 'Summit Glass Supply', 'sales@summitglass.ca', '403-555-0185', '2810 Barlow Trail NE', 'Calgary', 'T1Y 1A1', 'Canada'),
    (5, 'Kootenay Hardwoods', 'sales@kootenayhardwoods.ca', '250-555-0126', '410 Industrial Rd 2', 'Cranbrook', 'V1C 4J2', 'Canada'),
    (6, 'EcoInk Supplies', 'orders@ecoinksupplies.ca', '416-555-0167', '75 Ashwarren Rd', 'Toronto', 'M3J 1Z5', 'Canada'),
    (7, 'Pacific Fibre Co.', 'orders@pacificfibre.com', '503-555-0108', '2200 NW Front Ave', 'Portland', '97209', 'USA'),
    (8, 'Coulee Hemp Co.', 'info@couleehemp.ca', '403-555-0126', '330 36 St N', 'Lethbridge', 'T1H 5H4', 'Canada'),
    (9, 'Lacombe Valley Farms', 'milk@lacombevalleyfarms.ca', '403-555-0190', 'RR 3 Range Rd 261', 'Lacombe', 'T4L 2N3', 'Canada'),
    (10, 'Highland Coffee Importers', 'trade@highlandcoffee.ca', '604-555-0152', '880 Clark Dr', 'Vancouver', 'V5L 3J1', 'Canada'),
    (11, 'Cafe Andino Exports', 'export@cafeandino.co', '+57 604-555-0124', 'Carrera 43A 1-50', 'Medellin', '0500212', 'Colombia'),
    (12, 'Stampede Steel Supply', 'sales@stampedesteel.ca', '403-555-0162', '7015 Ogden Dale Rd SE', 'Calgary', 'T2C 2A4', 'Canada'),
    (13, 'Capital Metal Recyclers', 'buy@capitalmetal.ca', '780-555-0113', '12404 Yellowhead Trail NW', 'Edmonton', 'T5L 3C3', 'Canada'),
    (14, 'Second Circuit Components', 'parts@secondcircuit.ca', '905-555-0147', '6345 Dixie Rd', 'Mississauga', 'L5T 2E6', 'Canada'),
    (15, 'Saskatoon Botanicals Co.', 'hello@saskatoonbotanicals.ca', '306-555-0107', '3018 Millar Ave', 'Saskatoon', 'S7K 5Y2', 'Canada'),
    (16, 'Red Deer River Clay', 'orders@reddeerriverclay.ca', '403-555-0187', '1 Clay Pit Rd', 'Drumheller', 'T0J 0Y0', 'Canada'),
    (17, 'Peace River Resin Recyclers', 'sales@peaceriverresin.ca', '780-555-0179', '610920 97 Ave', 'Grande Prairie', 'T8V 3J1', 'Canada'),
    (18, 'Cascadia Outdoor Fabrics', 'orders@cascadiafabrics.com', '206-555-0114', '5500 4th Ave S', 'Seattle', '98108', 'USA'),
    (19, 'Sunrise Organic Farms', 'farm@sunriseorganic.ca', '403-555-0177', '48 Southridge Dr', 'Okotoks', 'T1S 1N1', 'Canada'),
    (20, 'Southern Alberta Growers', 'sales@sabgrowers.ca', '403-555-0157', '3205 2 Ave N', 'Lethbridge', 'T1H 0C1', 'Canada'),
    (21, 'Pacific Catch Seafood Supply', 'orders@pacificcatch.ca', '604-555-0160', '1290 Commissioner St', 'Vancouver', 'V5L 1A4', 'Canada'),
    (22, 'Amber Jar Packaging', 'sales@amberjar.ca', '204-555-0148', '1655 Church Ave', 'Winnipeg', 'R2X 1G9', 'Canada'),
    (23, 'GreenLeaf Packaging', 'orders@greenleafpackaging.ca', '403-555-0170', '4100 26 St NE', 'Calgary', 'T1Y 7E2', 'Canada'),
    (24, 'Northern Lights Biofuels', 'info@northernlightsbio.ca', '780-555-0116', '9502 132 Ave', 'Grande Prairie', 'T8V 6R4', 'Canada'),
    (25, 'Mountain Wool Co-op', 'wool@mountainwool.ca', '403-555-0146', '310 Railway St E', 'Cochrane', 'T4C 2C3', 'Canada'),
    (26, 'Western Can Supply', 'orders@westerncansupply.ca', '403-555-0139', '7720 54 St SE', 'Calgary', 'T2C 4R7', 'Canada'),
    (27, 'Foothills Pallet Recyclers', 'sales@foothillspallet.ca', '403-555-0173', '4612 61 Ave SE', 'Calgary', 'T2C 1Z3', 'Canada'),
    (28, 'Prairie Packaging Distributors', 'orders@prairiepackaging.ca', '780-555-0147', '11630 156 St NW', 'Edmonton', 'T5M 3T5', 'Canada'),
    (29, 'Prairie Rose Meats', 'orders@prairierosemeats.ca', '403-555-0109', '2815 5 Ave N', 'Lethbridge', 'T1H 0P1', 'Canada');

INSERT INTO ORGANIZATION_SUPPLIER(Organization_ID, Supplier_ID)
VALUES
    (1, 1),(1, 3),(1, 9),(1, 19),(1, 23),
    (2, 1),(2, 4),(2, 20),(2, 23),(2, 26),
    (3, 2),(3, 3),(3, 7),(3, 28),
    (4, 3),(4, 6),(4, 23),
    (5, 5), (5, 12), (5, 23), (5, 28),
    (6, 3),(6, 4),(6, 9),(6, 28),
    (7, 10),(7, 11),(7, 23),
    (8, 3),(8, 20),(8, 23),(8, 28),(8, 29),
    (9, 19),(9, 21),(9, 23),
    (10, 12),(10, 13),(10, 24),(10, 27),
    (11, 3),(11, 14),(11, 23),(11, 28),
    (12, 8),(12, 15),(12, 22),
    (13, 17),(13, 28),
    (14, 3),(14, 16),
    (15, 3), (15, 8), (15, 18), (15, 25), (15, 28);

INSERT INTO FACILITY(Facility_ID, Name, Hours, Phone_Number, Type, Street, City, Postal_Code, Country)
VALUES
    (1, 'Southside Recycling Depot', 'Mon-Sat 8:00-17:00', '403-555-0198', 'Recycling Depot', '4220 54 Ave SE', 'Calgary', 'T2C 2E4', 'Canada'),
    (2, 'Green Acres Compost Facility', 'Mon-Fri 7:00-16:00', '403-555-0123', 'Compost Facility', '10 Industrial Pl NE', 'Calgary', 'T2E 7Z6', 'Canada'),
    (3, 'Helping Hands Food Hub', 'Daily 9:00-18:00', '403-555-0141', 'Donation Centre', '1180 9 Ave SE', 'Calgary', 'T2G 0S9', 'Canada'),
    (4, 'Cedar Ridge Landfill', 'Daily 7:30-17:00', '403-555-0100', 'Landfill', '6800 Old Banff Coach Rd SW', 'Calgary', 'T3H 5M6', 'Canada'),
    (5, 'Second Life Reuse Centre', 'Tue-Sun 10:00-18:00', '780-555-0119', 'Reuse Centre', '9520 118 Ave NW', 'Edmonton', 'T5G 0N4', 'Canada'),
    (6, 'Northgate Landfill', 'Daily 7:00-17:00', '780-555-0111', 'Landfill', '17025 Fort Rd NW', 'Edmonton', 'T5Y 6H3', 'Canada'),
    (7, 'Timberline Wood Recovery', 'Mon-Fri 8:00-16:30', '403-555-0180', 'Recycling Depot', '105 Elk Run Blvd', 'Canmore', 'T1W 1L1', 'Canada'),
    (8, 'Capital Region Compost Hub', 'Mon-Sat 7:00-17:00', '780-555-0199', 'Compost Facility', '4704 Aurum Rd NE', 'Edmonton', 'T6S 1G2', 'Canada'),
    (9, 'Riverbend Landfill', 'Mon-Sat 8:00-17:00', '403-555-0163', 'Landfill', '3830 Riverside Dr', 'Red Deer', 'T4R 2X1', 'Canada'),
    (10, 'Lethbridge Food Rescue', 'Mon-Fri 9:00-17:00', '403-555-0149', 'Donation Centre', '1102 2 Ave S', 'Lethbridge', 'T1J 0E1', 'Canada'),
    (11, 'Prairie E-Waste Recyclers', 'Mon-Fri 8:00-16:00', '780-555-0141', 'E-Waste Recycler', '7110 99 St NW', 'Edmonton', 'T6E 3R2', 'Canada'),
    (12, 'Calgary Metal Recovery', 'Mon-Fri 7:00-16:30', '403-555-0115', 'Scrap Metal Yard', '3910 Ogden Rd SE', 'Calgary', 'T2G 4P8', 'Canada'),
    (13, 'Peace Region Landfill', 'Mon-Sat 8:00-17:00', '780-555-0128', 'Landfill', '14502 102 St', 'Grande Prairie', 'T8V 8B2', 'Canada'),
    (14, 'Westside Hazardous Waste Depot', 'Tue-Sat 9:00-16:00', '403-555-0196', 'Hazardous Waste Depot', '2215 37 St SW', 'Calgary', 'T3E 3A9', 'Canada'),
    (15, 'Lethbridge Regional Recycling', 'Mon-Sat 8:30-17:00', '403-555-0151', 'Recycling Depot', '2900 9 Ave N', 'Lethbridge', 'T1H 5E4', 'Canada'),
    (16, 'Northside Recycling Depot', 'Mon-Sat 8:00-17:00', '780-555-0142', 'Recycling Depot', '12555 125 St NW', 'Edmonton', 'T5L 0T1', 'Canada'),
    (17, 'Central Alberta Recycling Centre', 'Mon-Fri 8:00-17:00', '403-555-0156', 'Recycling Depot', '6720 Golden West Ave', 'Red Deer', 'T4P 1A7', 'Canada'),
    (18, 'Southern Alberta Regional Landfill', 'Mon-Sat 7:30-16:30', '403-555-0193', 'Landfill', '8100 43 St N', 'Lethbridge', 'T1H 6P6', 'Canada'),
    (19, 'Lethbridge Organics Facility', 'Mon-Fri 8:00-16:00', '403-555-0152', 'Compost Facility', '2110 32 St N', 'Lethbridge', 'T1H 5K9', 'Canada'),
    (20, 'Peace Region Recycling', 'Mon-Sat 9:00-17:00', '780-555-0115', 'Recycling Depot', '10310 79 Ave', 'Grande Prairie', 'T8W 2B9', 'Canada'),
    (21, 'Badlands Regional Landfill', 'Wed-Sun 9:00-16:00', '403-555-0120', 'Landfill', '1200 Hwy 10 E', 'Drumheller', 'T0J 0Y0', 'Canada'),
    (22, 'Threads Again Textile Depot', 'Tue-Sat 10:00-17:00', '403-555-0192', 'Reuse Centre', '1510 14 St SW', 'Calgary', 'T3C 1E2', 'Canada'),
    (23, 'Central Alberta Compost Site', 'Mon-Fri 8:00-16:00', '403-555-0133', 'Compost Facility', '5925 Burnt Park Dr', 'Red Deer', 'T4S 2L5', 'Canada'),
    (24, 'Bow Valley Bottle Depot', 'Mon-Sat 9:00-17:00', '403-555-0171', 'Bottle Depot', '1102 Bow Valley Trail', 'Canmore', 'T1W 1N6', 'Canada');

INSERT INTO FACILITY_ACCEPTED_MATERIALS(Accepted_Material, Facility_ID)
VALUES
    ('Cardboard', 1),('Paper', 1),('Glass', 1),('Aluminum Cans', 1),('Plastic Containers', 1),
    ('Food Scraps', 2),('Yard Waste', 2),('Compostable Packaging', 2),
    ('Surplus Food', 3),('Baked Goods', 3),
    ('Mixed Solid Waste', 4),('Construction Waste', 4),
    ('Textiles', 5),('Clothing', 5), ('Furniture', 5),
    ('Mixed Solid Waste', 6),('Construction Waste', 6),
    ('Wood Offcuts', 7),('Sawdust', 7),('Pallets', 7),
    ('Food Scraps', 8),('Coffee Chaff', 8),('Yard Waste', 8),
    ('Mixed Solid Waste', 9),
    ('Surplus Food', 10),('Fresh Produce', 10),
    ('Electronics', 11),('Batteries', 11),('Cables', 11),
    ('Steel', 12),('Aluminum', 12),('Copper', 12),
    ('Mixed Solid Waste', 13), ('Construction Waste', 13),
    ('Solvents', 14), ('Inks', 14),('Used Oil', 14),('Coolant', 14),('Ceramic Glazes', 14),
    ('Cardboard', 15),('Paper', 15),('Glass', 15),('Plastic Containers', 15),
    ('Cardboard', 16),('Paper', 16),('Glass', 16),
    ('Cardboard', 17),('Paper', 17),('Plastic Film', 17),
    ('Mixed Solid Waste', 18),
    ('Food Scraps', 19),('Yard Waste', 19),
    ('Cardboard', 20),('Paper', 20),('Plastic Containers', 20),
    ('Mixed Solid Waste', 21),
    ('Textiles', 22),('Clothing', 22),('Fabric Offcuts', 22),
    ('Food Scraps', 23),('Dairy Waste', 23),('Yard Waste', 23),
    ('Glass Bottles', 24),('Aluminum Cans', 24),('Plastic Bottles', 24);

INSERT INTO ORGANIZATION_FACILITY(Organization_ID, Facility_ID)
VALUES
    (1, 1),(1, 2),(1, 3),(1, 4),
    (2, 1),(2, 4),
    (3, 5),(3, 6),(3, 16),
    (4, 9),(4, 14),(4, 17),
    (5, 4),(5, 7),
    (6, 9),(6, 17),(6, 23),
    (7, 6), (7, 8),
    (8, 10), (8, 15), (8, 18), (8, 19),
    (9, 1), (9, 2), (9, 3), (9, 4),
    (10, 4), (10, 12), (10, 14),
    (11, 6), (11, 11),
    (12, 1), (12, 4),
    (13, 13), (13, 20),
    (14, 14), (14, 21),
    (15, 1), (15, 4), (15, 22);

INSERT INTO EQUIPMENT_INFO(Model_Number, Name)
VALUES
    ('BKO-4D', 'Deck Oven'), ('SM-80', 'Spiral Mixer'), ('PC-12', 'Proofing Cabinet'), ('BH-150G', 'Brewhouse Boiler'), ('GC-30', 'Glycol Chiller'),
    ('BL-24', 'Bottling Line'), ('ISM-9000', 'Industrial Sewing Machine'), ('FCT-200', 'Fabric Cutting Table'), ('GS-50', 'Garment Steamer'),
    ('OPP-5C', 'Offset Printing Press'), ('DC-1600', 'Die Cutter'), ('PB-60', 'Paper Baler'), ('CNC-R510', 'CNC Router'), ('DX-300', 'Dust Extractor'),
    ('PS-3200', 'Panel Saw'), ('HTST-5000', 'Pasteurizer'), ('BW-90', 'Bottle Washer'), ('RC-75', 'Refrigeration Compressor'),
    ('CR-60', 'Coffee Roaster'), ('AB-60', 'Afterburner'), ('BS-10', 'Bag Sealer'), ('WIC-20', 'Walk-in Cooler'), ('DF-8', 'Display Freezer'),
    ('CB-40', 'Cardboard Baler'), ('CO-10', 'Combi Oven'), ('DW-44', 'Commercial Dishwasher'), ('RH-6', 'Range Hood Fan'), ('LC-3015', 'Laser Cutter'),
    ('MIG-350', 'MIG Welder'), ('AC-75', 'Air Compressor'), ('RO-8', 'Reflow Oven'), ('BT-200', 'Battery Tester'), ('FE-40', 'Fume Extractor'),
    ('SMX-200', 'Soap Mixer'), ('FM-12', 'Filling Machine'), ('LB-5', 'Labeler'), ('IMM-450', 'Injection Moulding Machine'), ('PG-80', 'Plastic Granulator'),
    ('CT-30', 'Cooling Tower'), ('GK-40', 'Gas Kiln'), ('PW-3', 'Pottery Wheel'), ('PM-25', 'Pug Mill'), ('ISM-7000', 'Industrial Sewing Machine'),
    ('STM-1', 'Seam Taping Machine'), ('FCM-150', 'Fabric Cutting Machine');

INSERT INTO EQUIPMENT(Equipment_Number, Operating_Hours, Service_Interval, Last_Maintenance_Date, Model_Number, Organization_ID)
VALUES
    (1001, 14200, 1000, '2026-06-10', 'BKO-4D', 1), (1002, 6100, 500, '2026-03-22', 'SM-80', 1),(1003, 9800, 1500, '2026-08-05', 'PC-12', 1),
    (1004, 26500, 2000, '2026-05-14', 'BH-150G', 2),(1005, 31800, 1500, '2025-12-02', 'GC-30', 2),(1006, 11800, 1000, '2026-09-08', 'BL-24', 2),
    (1007, 5400, 800, '2026-08-01', 'ISM-9000', 3),(1008, 9700, 1200, '2026-02-17', 'FCT-200', 3),(1009, 3100, 600, '2026-09-29', 'GS-50', 3),
    (1010, 38900, 1200, '2026-07-19', 'OPP-5C', 4),(1011, 4100, 800, '2026-09-02', 'DC-1600', 4),(1012, 15200, 2000, '2025-11-20', 'PB-60', 4),
    (1013, 12750, 1000, '2026-04-30', 'CNC-R510', 5),(1014, 12900, 1500, '2026-08-15', 'DX-300', 5),(1015, 18400, 1500, '2026-01-12', 'PS-3200', 5),
    (1016, 41000, 2000, '2026-07-28', 'HTST-5000', 6),(1017, 28600, 1500, '2026-02-03', 'BW-90', 6),(1018, 49800, 4000, '2025-10-14', 'RC-75', 6),
    (1019, 12600, 800, '2026-09-12', 'CR-60', 7),(1020, 12600, 1000, '2026-03-03', 'AB-60', 7),(1021, 4300, 1000, '2026-06-24', 'BS-10', 7),
    (1022, 88500, 4000, '2026-05-06', 'WIC-20', 8),(1023, 60100, 4000, '2026-08-19', 'DF-8', 8),(1024, 5200, 1500, '2026-01-27', 'CB-40', 8),
    (1025, 13600, 1000, '2026-09-15', 'CO-10', 9),(1026, 19800, 1200, '2026-04-09', 'DW-44', 9),(1027, 24500, 2000, '2026-06-30', 'RH-6', 9),
    (1028, 15800, 1000, '2026-08-26', 'LC-3015', 10),(1029, 7200, 800, '2026-02-11', 'MIG-350', 10),(1030, 31500, 2000, '2026-03-18', 'AC-75', 10),
    (1031, 6900, 1000, '2026-07-14', 'RO-8', 11),(1032, 3400, 1200, '2026-05-21', 'BT-200', 11),(1033, 7100, 800, '2026-01-08', 'FE-40', 11),
    (1034, 4800, 600, '2026-09-03', 'SMX-200', 12),(1035, 3900, 800, '2026-04-16', 'FM-12', 12),(1036, 2600, 1000, '2026-08-07', 'LB-5', 12),
    (1037, 39500, 2000, '2026-08-11', 'IMM-450', 13),(1038, 21800, 1000, '2026-03-24', 'PG-80', 13),(1039, 52000, 3000, '2026-05-12', 'CT-30', 13),
    (1040, 9100, 500, '2026-08-20', 'GK-40', 14),(1041, 5200, 1000, '2026-06-02', 'PW-3', 14),(1042, 2800, 600, '2026-01-22', 'PM-25', 14),
    (1043, 6400, 800, '2026-09-17', 'ISM-7000', 15),(1044, 3500, 1000, '2026-02-26', 'STM-1', 15),(1045, 8200, 1200, '2026-07-07', 'FCM-150', 15);

CALL INSERT_MATERIAL_PRODUCT(1, 'Sourdough Loaf', 156000, 0, NULL, NULL, 'Organic wheat flour');
CALL INSERT_MATERIAL_PRODUCT(1, 'Sourdough Loaf', 156000, 0, NULL, NULL, 'Sea salt');
CALL INSERT_MATERIAL_PRODUCT(2, 'Butter Croissant', 104000, 0, NULL, NULL, 'Organic wheat flour');
CALL INSERT_MATERIAL_PRODUCT(2, 'Butter Croissant', 104000, 0, NULL, NULL, 'Butter');
CALL INSERT_MATERIAL_PRODUCT(2, 'Butter Croissant', 104000, 0, NULL, NULL, 'Free-range eggs');
CALL INSERT_MATERIAL_PRODUCT(3, 'Rye Loaf', 52000, 0, NULL, NULL, 'Rye flour');
CALL INSERT_MATERIAL_PRODUCT(3, 'Rye Loaf', 52000, 0, NULL, NULL, 'Organic wheat flour');
CALL INSERT_MATERIAL_PRODUCT(3, 'Rye Loaf', 52000, 0, NULL, NULL, 'Caraway seeds');
CALL INSERT_MATERIAL_PRODUCT(4, 'Lager (6-pack of bottles)', 96000, 0, 2, 'Cut water use to 4 L per litre of beer', 'Malted barley');
CALL INSERT_MATERIAL_PRODUCT(4, 'Lager (6-pack of bottles)', 96000, 0, 2, 'Cut water use to 4 L per litre of beer', 'Hops');
CALL INSERT_MATERIAL_PRODUCT(4, 'Lager (6-pack of bottles)', 96000, 0, 2, 'Cut water use to 4 L per litre of beer', 'Brewing water');
CALL INSERT_MATERIAL_PRODUCT(5, 'Pale ale (4-pack of cans)', 72000, 0, 2, 'Cut water use to 4 L per litre of beer', 'Malted barley');
CALL INSERT_MATERIAL_PRODUCT(5, 'Pale ale (4-pack of cans)', 72000, 0, 2, 'Cut water use to 4 L per litre of beer', 'Hops');
CALL INSERT_MATERIAL_PRODUCT(5, 'Pale ale (4-pack of cans)', 72000, 0, 2, 'Cut water use to 4 L per litre of beer', 'Brewing water');
CALL INSERT_MATERIAL_PRODUCT(6, 'IPA (keg)', 2400, 0, 2, 'Cut water use to 4 L per litre of beer', 'Malted barley');
CALL INSERT_MATERIAL_PRODUCT(6, 'IPA (keg)', 2400, 0, 2, 'Cut water use to 4 L per litre of beer', 'Hops');
CALL INSERT_MATERIAL_PRODUCT(6, 'IPA (keg)', 2400, 0, 2, 'Cut water use to 4 L per litre of beer', 'Brewing water');
CALL INSERT_MATERIAL_PRODUCT(7, 'Recycled rain jacket', 8500, 85, 3, 'Use 60% recycled fabric', 'Recycled polyester fabric');
CALL INSERT_MATERIAL_PRODUCT(7, 'Recycled rain jacket', 8500, 85, 3, 'Use 60% recycled fabric', 'Zipper');
CALL INSERT_MATERIAL_PRODUCT(7, 'Recycled rain jacket', 8500, 85, 3, 'Use 60% recycled fabric', 'Waterproof coating');
CALL INSERT_MATERIAL_PRODUCT(8, 'Organic cotton T-shirt', 24000, 0, 3, 'Use 60% recycled fabric', 'Organic cotton fabric');
CALL INSERT_MATERIAL_PRODUCT(8, 'Organic cotton T-shirt', 24000, 0, 3, 'Use 60% recycled fabric', 'Cotton thread');
CALL INSERT_MATERIAL_PRODUCT(16, 'Whole milk (1 L glass bottle)', 1300000, 0, NULL, NULL, 'Raw milk');
CALL INSERT_MATERIAL_PRODUCT(17, 'Cream (500 mL carton)', 180000, 0, NULL, NULL, 'Raw milk');
CALL INSERT_MATERIAL_PRODUCT(22, 'Packaged ground beef (450 g)', 96000, 0, NULL, NULL, 'Local beef');
CALL INSERT_MATERIAL_PRODUCT(23, 'Bagged salad mix', 120000, 0, NULL, NULL, 'Local produce');
CALL INSERT_MATERIAL_PRODUCT(30, 'Steel mounting bracket', 48000, 35, NULL, NULL, 'Steel sheet');
CALL INSERT_MATERIAL_PRODUCT(45, 'Merino base layer', 12000, 0, NULL, NULL, 'Merino wool');
CALL INSERT_MATERIAL_PRODUCT(20, 'Ground coffee (340 g bag)', 80000, 0, NULL, NULL, 'Green coffee beans (Colombia)');
CALL INSERT_MATERIAL_PRODUCT(9, 'Fleece pullover', 11000, 80, 3, 'Use 60% recycled fabric', 'Recycled polyester fleece');
CALL INSERT_MATERIAL_PRODUCT(9, 'Fleece pullover', 11000, 80, 3, 'Use 60% recycled fabric', 'Polyester thread');
CALL INSERT_MATERIAL_PRODUCT(13, 'Oak dining table', 420, 8, NULL, NULL, 'FSC-certified oak lumber');
CALL INSERT_MATERIAL_PRODUCT(13, 'Oak dining table', 420, 8, NULL, NULL, 'Steel table legs');
CALL INSERT_MATERIAL_PRODUCT(13, 'Oak dining table', 420, 8, NULL, NULL, 'Plant-based finish');
CALL INSERT_MATERIAL_PRODUCT(14, 'Reclaimed pine bookshelf', 650, 100, NULL, NULL, 'Reclaimed pine boards');
CALL INSERT_MATERIAL_PRODUCT(14, 'Reclaimed pine bookshelf', 650, 100, NULL, NULL, 'Plant-based finish');
CALL INSERT_MATERIAL_PRODUCT(15, 'Oak dining chair', 1900, 0, NULL, NULL, 'FSC-certified oak lumber');
CALL INSERT_MATERIAL_PRODUCT(15, 'Oak dining chair', 1900, 0, NULL, NULL, 'Wood glue');
CALL INSERT_MATERIAL_PRODUCT(15, 'Oak dining chair', 1900, 0, NULL, NULL, 'Plant-based finish');
CALL INSERT_MATERIAL_PRODUCT(18, 'Aged cheddar (500 g block)', 64000, 0, NULL, NULL, 'Raw milk');
CALL INSERT_MATERIAL_PRODUCT(18, 'Aged cheddar (500 g block)', 64000, 0, NULL, NULL, 'Cheese cultures');
CALL INSERT_MATERIAL_PRODUCT(18, 'Aged cheddar (500 g block)', 64000, 0, NULL, NULL, 'Salt');
CALL INSERT_MATERIAL_PRODUCT(19, 'Whole bean coffee (340 g bag)', 150000, 0, NULL, NULL, 'Green coffee beans (Ethiopia)');
CALL INSERT_MATERIAL_PRODUCT(19, 'Whole bean coffee (340 g bag)', 150000, 0, NULL, NULL, 'Green coffee beans (Colombia)');
CALL INSERT_MATERIAL_PRODUCT(21, 'Espresso blend (1 kg bag)', 18000, 0, NULL, NULL, 'Green coffee beans (Ethiopia)');
CALL INSERT_MATERIAL_PRODUCT(21, 'Espresso blend (1 kg bag)', 18000, 0, NULL, NULL, 'Green coffee beans (Colombia)');
CALL INSERT_MATERIAL_PRODUCT(24, 'Deli sandwich', 85000, 0, NULL, NULL, 'Bread');
CALL INSERT_MATERIAL_PRODUCT(24, 'Deli sandwich', 85000, 0, NULL, NULL, 'Local produce');
CALL INSERT_MATERIAL_PRODUCT(24, 'Deli sandwich', 85000, 0, NULL, NULL, 'Deli meat');
CALL INSERT_MATERIAL_PRODUCT(25, 'Takeout meal', 62000, 0, NULL, NULL, 'Organic vegetables');
CALL INSERT_MATERIAL_PRODUCT(25, 'Takeout meal', 62000, 0, NULL, NULL, 'Sustainable seafood');
CALL INSERT_MATERIAL_PRODUCT(25, 'Takeout meal', 62000, 0, NULL, NULL, 'Rice');
CALL INSERT_MATERIAL_PRODUCT(26, 'Dine-in meal', 140000, 0, 9, 'Divert 80% of waste from landfill', 'Organic vegetables');
CALL INSERT_MATERIAL_PRODUCT(26, 'Dine-in meal', 140000, 0, 9, 'Divert 80% of waste from landfill', 'Sustainable seafood');
CALL INSERT_MATERIAL_PRODUCT(26, 'Dine-in meal', 140000, 0, 9, 'Divert 80% of waste from landfill', 'Local beef');
CALL INSERT_MATERIAL_PRODUCT(27, 'Catering tray', 3800, 0, NULL, NULL, 'Organic vegetables');
CALL INSERT_MATERIAL_PRODUCT(27, 'Catering tray', 3800, 0, NULL, NULL, 'Sustainable seafood');
CALL INSERT_MATERIAL_PRODUCT(28, 'Steel staircase', 3800, 35, NULL, NULL, 'Steel sheet');
CALL INSERT_MATERIAL_PRODUCT(28, 'Steel staircase', 3800, 35, NULL, NULL, 'Welding wire');
CALL INSERT_MATERIAL_PRODUCT(28, 'Steel staircase', 3800, 35, NULL, NULL, 'Powder coating');
CALL INSERT_MATERIAL_PRODUCT(29, 'Aluminum railing (per metre)', 5200, 80, NULL, NULL, 'Recycled aluminum bar');
CALL INSERT_MATERIAL_PRODUCT(29, 'Aluminum railing (per metre)', 5200, 80, NULL, NULL, 'Stainless steel fasteners');
CALL INSERT_MATERIAL_PRODUCT(31, 'Refurbished laptop', 6200, 70, NULL, NULL, 'Refurbished circuit boards');
CALL INSERT_MATERIAL_PRODUCT(31, 'Refurbished laptop', 6200, 70, NULL, NULL, 'Lithium-ion battery cells');
CALL INSERT_MATERIAL_PRODUCT(31, 'Refurbished laptop', 6200, 70, NULL, NULL, 'Recycled aluminum casing');
CALL INSERT_MATERIAL_PRODUCT(32, 'Refurbished phone', 14500, 75, NULL, NULL, 'Refurbished circuit boards');
CALL INSERT_MATERIAL_PRODUCT(32, 'Refurbished phone', 14500, 75, NULL, NULL, 'Lithium-ion battery cells');
CALL INSERT_MATERIAL_PRODUCT(32, 'Refurbished phone', 14500, 75, NULL, NULL, 'Replacement glass screen');
CALL INSERT_MATERIAL_PRODUCT(33, 'Replacement battery pack', 9800, 10, NULL, NULL, 'Lithium-ion battery cells');
CALL INSERT_MATERIAL_PRODUCT(33, 'Replacement battery pack', 9800, 10, NULL, NULL, 'Battery management board');
CALL INSERT_MATERIAL_PRODUCT(34, 'Hemp hand cream (100 mL jar)', 36000, 0, 12, 'Use only organic plant oils', 'Hemp seed oil');
CALL INSERT_MATERIAL_PRODUCT(34, 'Hemp hand cream (100 mL jar)', 36000, 0, 12, 'Use only organic plant oils', 'Organic shea butter');
CALL INSERT_MATERIAL_PRODUCT(34, 'Hemp hand cream (100 mL jar)', 36000, 0, 12, 'Use only organic plant oils', 'Beeswax');
CALL INSERT_MATERIAL_PRODUCT(35, 'Shea body butter (100 mL jar)', 24000, 0, 12, 'Use only organic plant oils', 'Organic shea butter');
CALL INSERT_MATERIAL_PRODUCT(35, 'Shea body butter (100 mL jar)', 24000, 0, 12, 'Use only organic plant oils', 'Sunflower oil');
CALL INSERT_MATERIAL_PRODUCT(36, 'Lip balm (tin)', 52000, 0, 12, 'Use only organic plant oils', 'Beeswax');
CALL INSERT_MATERIAL_PRODUCT(36, 'Lip balm (tin)', 52000, 0, 12, 'Use only organic plant oils', 'Hemp seed oil');
CALL INSERT_MATERIAL_PRODUCT(36, 'Lip balm (tin)', 52000, 0, 12, 'Use only organic plant oils', 'Organic shea butter');
CALL INSERT_MATERIAL_PRODUCT(37, 'Recycled HDPE storage crate', 85000, 100, NULL, NULL, 'Recycled HDPE pellets');
CALL INSERT_MATERIAL_PRODUCT(37, 'Recycled HDPE storage crate', 85000, 100, NULL, NULL, 'Colour masterbatch');
CALL INSERT_MATERIAL_PRODUCT(38, 'HDPE drainage pipe (6 m)', 22000, 40, NULL, NULL, 'Recycled HDPE pellets');
CALL INSERT_MATERIAL_PRODUCT(38, 'HDPE drainage pipe (6 m)', 22000, 40, NULL, NULL, 'Virgin HDPE pellets');
CALL INSERT_MATERIAL_PRODUCT(39, 'Plastic lumber board', 40000, 85, NULL, NULL, 'Recycled HDPE pellets');
CALL INSERT_MATERIAL_PRODUCT(39, 'Plastic lumber board', 40000, 85, NULL, NULL, 'Colour masterbatch');
CALL INSERT_MATERIAL_PRODUCT(39, 'Plastic lumber board', 40000, 85, NULL, NULL, 'UV stabilizer');
CALL INSERT_MATERIAL_PRODUCT(40, 'Stoneware mug', 26000, 20, NULL, NULL, 'Stoneware clay');
CALL INSERT_MATERIAL_PRODUCT(40, 'Stoneware mug', 26000, 20, NULL, NULL, 'Reclaimed clay');
CALL INSERT_MATERIAL_PRODUCT(40, 'Stoneware mug', 26000, 20, NULL, NULL, 'Glaze materials');
CALL INSERT_MATERIAL_PRODUCT(41, 'Dinner plate', 18000, 20, NULL, NULL, 'Stoneware clay');
CALL INSERT_MATERIAL_PRODUCT(41, 'Dinner plate', 18000, 20, NULL, NULL, 'Reclaimed clay');
CALL INSERT_MATERIAL_PRODUCT(41, 'Dinner plate', 18000, 20, NULL, NULL, 'Glaze materials');
CALL INSERT_MATERIAL_PRODUCT(42, 'Garden planter', 7500, 45, NULL, NULL, 'Stoneware clay');
CALL INSERT_MATERIAL_PRODUCT(42, 'Garden planter', 7500, 45, NULL, NULL, 'Reclaimed clay');
CALL INSERT_MATERIAL_PRODUCT(43, 'Rain shell jacket', 9500, 90, NULL, NULL, 'Recycled nylon fabric');
CALL INSERT_MATERIAL_PRODUCT(43, 'Rain shell jacket', 9500, 90, NULL, NULL, 'Waterproof membrane');
CALL INSERT_MATERIAL_PRODUCT(43, 'Rain shell jacket', 9500, 90, NULL, NULL, 'Zipper');
CALL INSERT_MATERIAL_PRODUCT(44, 'Canvas daypack', 7200, 30, NULL, NULL, 'Hemp canvas');
CALL INSERT_MATERIAL_PRODUCT(44, 'Canvas daypack', 7200, 30, NULL, NULL, 'Recycled nylon fabric');
CALL INSERT_MATERIAL_PRODUCT(44, 'Canvas daypack', 7200, 30, NULL, NULL, 'Buckles');

CALL INSERT_PACKAGING_PRODUCT(10, 'Printed shipping box', 420000, 90, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(11, 'Printed paper bag', 260000, 60, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(12, 'Compostable food wrap', 9000, 0, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(46, 'Kraft paper bread bag', 144000, 60, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(47, 'Corrugated cardboard box', 10800, 80, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(48, 'Glass beer bottle', 192000, 45, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(49, 'Aluminium can', 120000, 70, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(50, 'Paperboard six-pack carrier', 54000, 70, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(51, 'Plastic mailer bag', 30000, 0, NULL, NULL, 'Not Recyclable');
CALL INSERT_PACKAGING_PRODUCT(52, 'Paper hang tag', 72000, 100, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(53, 'Cardboard shipping box', 18000, 80, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(54, 'Corrugated cardboard box', 180000, 90, 4, 'Replace all plastic packaging with paper', 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(55, 'Paper strapping', 24000, 100, 4, 'Replace all plastic packaging with paper', 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(56, 'Kraft packing paper', 36000, 100, 4, 'Replace all plastic packaging with paper', 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(57, 'Moulded pulp corner protector', 14400, 100, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(58, 'Bubble wrap (roll)', 3000, 0, NULL, NULL, 'Not Recyclable');
CALL INSERT_PACKAGING_PRODUCT(59, 'Furniture blanket', 400, 60, NULL, NULL, 'Reusable');
CALL INSERT_PACKAGING_PRODUCT(60, 'Returnable glass milk bottle', 360000, 40, 6, 'Switch all milk bottles to returnable glass', 'Reusable');
CALL INSERT_PACKAGING_PRODUCT(61, 'Paperboard milk carton', 264000, 25, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(62, 'HDPE bottle cap', 360000, 0, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(63, 'Compostable coffee bag', 108000, 0, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(64, 'Corrugated cardboard box', 8400, 85, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(65, 'Polystyrene foam meat tray', 72000, 0, 8, 'Phase out foam meat trays', 'Not Recyclable');
CALL INSERT_PACKAGING_PRODUCT(66, 'Paper grocery bag', 480000, 40, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(67, 'Compostable produce bag', 300000, 0, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(68, 'Compostable takeout container', 168000, 0, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(69, 'PLA-lined paper cup', 108000, 0, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(70, 'Paper takeout bag', 60000, 40, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(71, 'Wooden pallet', 3600, 0, NULL, NULL, 'Reusable');
CALL INSERT_PACKAGING_PRODUCT(72, 'Steel strapping', 10800, 30, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(73, 'Recycled cardboard box', 31200, 85, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(74, 'Anti-static plastic bag', 31200, 0, NULL, NULL, 'Not Recyclable');
CALL INSERT_PACKAGING_PRODUCT(75, 'Polystyrene packing peanuts (bag)', 900, 0, NULL, NULL, 'Not Recyclable');
CALL INSERT_PACKAGING_PRODUCT(76, 'Moulded pulp insert', 31200, 100, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(77, 'Amber glass jar', 72000, 30, NULL, NULL, 'Reusable');
CALL INSERT_PACKAGING_PRODUCT(78, 'Paper label', 72000, 50, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(79, 'Paper mailer', 18000, 100, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(80, 'Cornstarch packing peanuts (bag)', 600, 0, NULL, NULL, 'Compostable');
CALL INSERT_PACKAGING_PRODUCT(81, 'Polypropylene bulk bag', 1440, 0, NULL, NULL, 'Reusable');
CALL INSERT_PACKAGING_PRODUCT(82, 'Corrugated cardboard box', 36000, 80, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(83, 'LDPE pallet wrap (roll)', 4800, 30, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(84, 'Corrugated cardboard box', 9600, 80, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(85, 'Recycled packing paper', 19200, 100, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(86, 'Bubble wrap (roll)', 360, 0, NULL, NULL, 'Not Recyclable');
CALL INSERT_PACKAGING_PRODUCT(87, 'Recycled paper mailer', 38400, 100, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(88, 'Paper hang tag', 38400, 100, NULL, NULL, 'Recyclable');
CALL INSERT_PACKAGING_PRODUCT(89, 'Recycled LDPE poly bag', 38400, 50, NULL, NULL, 'Recyclable');

INSERT INTO TRANSPORT_METHOD(Transport_ID, Type, Fuel_Type, Distance, Weight, Emission_Factor, Organization_ID, End_Goal)
VALUES
    (1, 'Van delivery', 'Electric', 35, 0.8, 0.01759, 1, NULL),(2, 'Van delivery', 'Diesel', 42, 0.9, 0.32, 1, NULL),(3, 'Van delivery', 'Electric', 28, 0.6, 0.01759, 1, NULL),
    (4, 'Van delivery', 'Diesel', 55, 1.1, 0.32, 1, NULL),(5, 'Truck freight', 'Diesel', 150, 6, 0.129, 1, NULL),(6, 'Truck freight', 'Diesel', 300, 12, 0.129, 2, NULL),
    (7, 'Truck freight', 'Diesel', 970, 10, 0.129, 2, NULL),(8, 'Van delivery', 'Diesel', 40, 1.2, 0.32, 2, NULL),(9, 'Truck freight', 'Diesel', 215, 14, 0.129, 2, NULL),
    (10, 'Rail freight', 'Diesel', 1330, 20, 0.01167, 2, NULL),(11, 'Air freight', 'Jet fuel', 2800, 0.5, 0.69, 3, NULL),(12, 'Rail freight', 'Diesel', 1150, 4, 0.01167, 3, NULL),
    (13, 'Truck freight', 'Diesel', 300, 3, 0.129, 3, NULL),(14, 'Air freight', 'Jet fuel', 3000, 0.4, 0.69, 3, NULL), (15, 'Truck freight', 'Renewable diesel', 1150, 5, 0.015, 3, NULL),
    (16, 'Truck freight', 'Renewable diesel', 150, 8, 0.015, 4, NULL),(17, 'Truck freight', 'Diesel', 160, 10, 0.129, 4, NULL),(18, 'Truck freight', 'Renewable diesel', 145, 7, 0.015, 4, NULL),
    (19, 'Truck freight', 'Diesel', 420, 9, 0.129, 4, NULL),(20, 'Van delivery', 'Diesel', 20, 1, 0.32, 4, NULL),(21, 'Truck freight', 'Diesel', 105, 6, 0.129, 5, 'Reduce shipping emissions by 25%'),
    (22, 'Rail freight', 'Diesel', 3500, 9, 0.01167, 5, 'Reduce shipping emissions by 25%'),(23, 'Truck freight', 'Diesel', 875, 7, 0.129, 5, 'Reduce shipping emissions by 25%'),
    (24, 'Rail freight', 'Diesel', 1300, 8, 0.01167, 5, 'Reduce shipping emissions by 25%'),(25, 'Van delivery', 'Diesel', 95, 0.8, 0.32, 5, 'Reduce shipping emissions by 25%'),
    (26, 'Truck freight', 'Diesel', 150, 18, 0.129, 6, NULL),(27, 'Truck freight', 'Diesel', 120, 16, 0.129, 6, NULL),(28, 'Van delivery', 'Diesel', 30, 2, 0.32, 6, NULL),
    (29, 'Truck freight', 'Natural gas', 150, 15, 0.105, 6, NULL),(30, 'Truck freight', 'Natural gas', 125, 17, 0.105, 6, NULL),(31, 'Ocean freight', 'Heavy fuel oil', 9800, 12, 0.012, 7, NULL),
    (32, 'Ocean freight', 'Heavy fuel oil', 16000, 14, 0.012, 7, NULL),(33, 'Truck freight', 'Diesel', 1150, 26, 0.129, 7, NULL),(34, 'Van delivery', 'Electric', 25, 0.5, 0.01759, 7, NULL),
    (35, 'Truck freight', 'Diesel', 300, 2, 0.129, 7, NULL),(36, 'Truck freight', 'Diesel', 215, 15, 0.129, 8, NULL),(37, 'Truck freight', 'Diesel', 225, 14, 0.129, 8, NULL),
    (38, 'Truck freight', 'Diesel', 1100, 18, 0.129, 8, NULL),(39, 'Van delivery', 'Electric', 15, 0.6, 0.01759, 8, NULL),(40, 'Truck freight', 'Diesel', 45, 9, 0.129, 8, NULL),
    (41, 'Van delivery', 'Electric', 20, 0.5, 0.01759, 9, NULL),(42, 'Van delivery', 'Diesel', 35, 0.7, 0.32, 9, NULL),(43, 'Truck freight', 'Diesel', 970, 3, 0.129, 9, NULL),
    (44, 'Air freight', 'Jet fuel', 1000, 0.3, 0.69, 9, NULL),(45, 'Van delivery', 'Electric', 40, 0.8, 0.01759, 9, NULL),(46, 'Truck freight', 'Diesel', 300, 22, 0.129, 10, NULL),
    (47, 'Truck freight', 'Diesel', 300, 20, 0.129, 10, NULL),(48, 'Rail freight', 'Diesel', 1300, 28, 0.01167, 10, NULL),(49, 'Truck freight', 'Diesel', 150, 18, 0.129, 10, NULL),
    (50, 'Truck freight', 'Diesel', 620, 16, 0.129, 10, NULL),(51, 'Air freight', 'Jet fuel', 2700, 0.3, 0.69, 11, NULL),(52, 'Truck freight', 'Diesel', 3300, 0.8, 0.129, 11, NULL),
    (53, 'Van delivery', 'Electric', 20, 0.3, 0.01759, 11, NULL),(54, 'Truck freight', 'Diesel', 300, 1.2, 0.129, 11, NULL),(55, 'Air freight', 'Jet fuel', 1150, 0.2, 0.69, 11, NULL),
    (56, 'Truck freight', 'Diesel', 1330, 1.5, 0.129, 12, NULL),(57, 'Truck freight', 'Diesel', 620, 0.8, 0.129, 12, NULL),(58, 'Van delivery', 'Electric', 25, 0.3, 0.01759, 12, NULL),
    (59, 'Air freight', 'Jet fuel', 2700, 0.15, 0.69, 12, NULL),(60, 'Truck freight', 'Diesel', 300, 0.6, 0.129, 12, NULL),(61, 'Truck freight', 'Diesel', 460, 24, 0.129, 13, NULL),
    (62, 'Rail freight', 'Diesel', 1100, 40, 0.01167, 13, NULL),(63, 'Truck freight', 'Diesel', 760, 22, 0.129, 13, NULL),(64, 'Truck freight', 'Diesel', 460, 20, 0.129, 13, NULL),
    (65, 'Rail freight', 'Diesel', 1900, 35, 0.01167, 13, NULL),(66, 'Van delivery', 'Diesel', 135, 0.6, 0.32, 14, NULL),(67, 'Truck freight', 'Diesel', 135, 2.5, 0.129, 14, NULL),
    (68, 'Van delivery', 'Diesel', 100, 0.4, 0.32, 14, NULL),(69, 'Truck freight', 'Diesel', 280, 1.8, 0.129, 14, NULL),(70, 'Air freight', 'Jet fuel', 2900, 0.05, 0.69, 14, NULL),
    (71, 'Truck freight', 'Diesel', 1180, 1.6, 0.129, 15, NULL),(72, 'Air freight', 'Jet fuel', 2700, 0.2, 0.69, 15, NULL),(73, 'Rail freight', 'Diesel', 3400, 3, 0.01167, 15, NULL),
    (74, 'Truck freight', 'Diesel', 35, 0.8, 0.129, 15, NULL),(75, 'Van delivery', 'Electric', 30, 0.4, 0.01759, 15, NULL);

INSERT INTO REPAIRS(Repair_Number, Item, Date_Repaired, Product_Lifetime_Extension, Organization_ID, End_Goal)
VALUES
    (101, 'Spiral mixer gearbox', '2026-03-22', 24, 1, 'Reduce landfill waste by 30%'),(102, 'Bottling line filler valves', '2026-09-08', 18, 2, 'Cut water use to 4 L per litre of beer'),(103, 'Die cutter cutting die', '2026-09-02', 12, 4, 'Replace all plastic packaging with paper'),
    (104, 'Delivery van fuel injectors', '2026-07-14', 24, 5, 'Reduce shipping emissions by 25%'),(105, 'Bottle washer spray nozzles', '2026-02-03', 24, 6, 'Switch all milk bottles to returnable glass'),(106, 'Afterburner burner nozzle', '2026-03-03', 30, 7, 'Cut roaster natural gas use by 15%'),
    (107, 'Commercial dishwasher wash pump', '2026-04-09', 24, 9, 'Divert 80% of waste from landfill'),(108, 'Air compressor air filters and oil', '2026-03-18', 12, 10, 'Cut grid electricity use by 15%'),(109, 'Customer laptops (battery replacement)', '2025-10-22', 24, 11, 'Send all e-waste to certified recyclers'),
    (110, 'Glaze spray booth filter housing', '2026-05-06', 12, 14, 'Send no glaze waste to landfill'),(111, 'Customer tents (pole and fabric repair)', '2026-02-21', 60, 15, 'Avoid 500 kg of waste a year through repairs');

INSERT INTO WASTE_AVOIDED(Waste_Avoided, Repair_Number, Organization_ID)
VALUES
    ('180kg', 101, 1), ('35kg', 102, 2), ('12kg', 102, 2), ('60kg', 103, 4), ('410kg', 103, 4), ('45kg', 104, 5), ('64kg', 104, 5), ('220kg', 105, 6), ('150kg', 105, 6), ('30kg', 106, 7), ('95kg', 106, 7), ('170kg', 107, 9),
    ('210kg', 108, 10), ('110kg', 108, 10), ('38kg', 109, 11), ('85kg', 109, 11), ('310kg', 110, 14), ('28kg', 110, 14), ('88kg', 111, 15);

INSERT INTO SUGGESTION(Suggestion_ID, Description, Category, Difficulty, Trade_Offs, Estimated_Effects, Suggestion_Date)
VALUES
    (1, 'Capture waste heat from ovens or kilns to pre-heat water or air', 'Energy', 'Medium', 'High upfront cost with a 3 to 4 year payback', 'Cuts natural gas use by about 15%', '2026-09-02'),
    (2, 'Send unsold food to a food bank or food rescue group', 'Waste', 'Low', 'Staff time to arrange pickups', 'Keeps about 100 kg of food a month out of landfill', '2026-09-02'),
    (3, 'Add rooftop or carport solar panels', 'Energy', 'High', 'Large capital cost and less output in winter', 'Raises the solar share of electricity by 10 to 20 points', '2026-03-25'),
    (4, 'Reuse final rinse water for the next pre-rinse', 'Water', 'Medium', 'New tanks and food safety testing needed', 'Saves about 60 m3 of water a month', '2026-07-15'),
    (5, 'Sell or donate production offcuts to other makers', 'Waste', 'Low', 'Small revenue and needs sorting space', 'Keeps most offcuts out of landfill', '2026-09-20'),
    (6, 'Switch to recycled or reclaimed raw materials', 'Materials', 'Medium', 'Recycled materials can cost more and vary in quality', 'Raises the recycled content of products', '2026-09-20'),
    (7, 'Replace old lights with LED fixtures', 'Energy', 'Low', 'Old fixtures need proper disposal', 'Cuts lighting electricity use by about half', '2026-08-11'),
    (8, 'Replace an old baler with an energy-efficient model', 'Waste', 'Medium', 'Spends money before the old baler fails', 'Bales more recyclables and uses less electricity', '2026-08-11'),
    (9, 'Move long-distance shipments from truck to rail', 'Transport', 'Medium', 'Longer delivery times for customers', 'Cuts shipping emissions by about 30%', '2026-10-01'),
    (10, 'Replace plastic protective packaging with moulded pulp', 'Packaging', 'Low', 'Pulp takes more storage space', 'Removes non-recyclable plastic from shipments', '2026-10-01'),
    (11, 'Install a heat exchanger on pasteurizers or roasters', 'Energy', 'High', 'Needs a shutdown to install', 'Cuts natural gas use by about 12%', '2026-04-30'),
    (12, 'Send whey or spent grain to a farm biogas digester', 'Waste', 'Medium', 'Depends on a partner farm having capacity', 'Turns food by-products into energy as well as feed', '2026-04-30'),
    (13, 'Tune burners and afterburners once a year', 'Energy', 'Low', 'Equipment is paused for a day or two', 'Lowers natural gas use by about 5 to 10%', '2026-02-12'),
    (14, 'Give compostable by-products to community gardens', 'Waste', 'Low', 'Pickups are irregular', 'Saves compost fees and builds community ties', '2026-02-12'),
    (15, 'Add glass doors to open fridges', 'Energy', 'Medium', 'Some shoppers find doors less convenient', 'Cuts refrigeration electricity use by about 30%', '2026-03-25'),
    (16, 'Replace foam trays with moulded pulp trays', 'Packaging', 'Low', 'Pulp trays cost about 20% more', 'Removes non-recyclable foam from the store', '2026-03-25'),
    (17, 'Install low-flow spray valves at washing stations', 'Water', 'Low', 'Staff need to adjust to lower pressure', 'Saves about 15% of washing water', '2026-07-31'),
    (18, 'Weigh food waste daily to adjust portions and orders', 'Waste', 'Medium', 'Adds a daily task for staff', 'Usually cuts food waste by 10 to 20%', '2026-07-31'),
    (19, 'Find and fix compressed air leaks', 'Energy', 'Low', 'Short production pause during repairs', 'Cuts compressor electricity use by up to 20%', '2026-06-10'),
    (20, 'Replace diesel forklifts with electric models', 'Energy', 'High', 'High upfront cost and charging space needed', 'Removes forklift diesel emissions', '2026-06-10'),
    (21, 'Offer a discount for returned old batteries and devices', 'Waste', 'Low', 'Discount costs and storage space', 'More batteries reach certified recyclers', '2026-05-15'),
    (22, 'Add battery storage to use more solar power', 'Energy', 'High', 'Long payback period', 'Raises the share of electricity from solar', '2026-05-15'),
    (23, 'Add refill stations for reusable containers', 'Packaging', 'Medium', 'Needs staff training and cleaning routines', 'More containers reused instead of new ones bought', '2026-08-28'),
    (24, 'Buy certified organic ingredients', 'Materials', 'Medium', 'Organic ingredients cost about 25% more', 'Closes the gap on organic sourcing goals', '2026-08-28'),
    (25, 'Upgrade granulators so more scrap can be reground', 'Waste', 'Medium', 'Regrind can affect product colour', 'Less plastic scrap sent to landfill', '2026-01-25'),
    (26, 'Buy more electricity through a wind power contract', 'Energy', 'Low', 'Slightly higher price per kWh', 'Raises the share of renewable electricity', '2026-01-25'),
    (27, 'Add a heat exchanger to the cooling water loop', 'Water', 'Medium', 'Needs a shutdown to install', 'Recycles more cooling water', '2026-01-25'),
    (28, 'Fire only full kiln or oven loads', 'Energy', 'Medium', 'Longer wait for some orders', 'Cuts gas use by about 10%', '2026-05-29'),
    (29, 'Hold monthly repair events for customers', 'Waste', 'Medium', 'Needs volunteer and staff time', 'Keeps more products in use and out of landfill', '2026-09-10'),
    (30, 'Switch delivery vans to electric models', 'Energy', 'Medium', 'High upfront cost and charging stations needed', 'Removes van tailpipe emissions', '2026-10-15');

INSERT INTO ORGANIZATION_SUGGESTION(Organization_ID, Suggestion_ID)
VALUES
    (1, 1), (1, 2), (1, 14), (1, 18), (1, 28),
    (2, 3), (2, 4), (2, 12), (2, 17), (2, 22),
    (3, 5), (3, 6), (3, 10), (3, 29),
    (4, 7), (4, 8), (4, 19), (4, 26), (4, 27), 
    (5, 5), (5, 6), (5, 9), (5, 10), (5, 29), 
    (6, 4), (6, 11), (6, 12), (6, 17),
    (7, 11), (7, 13), (7, 14),
    (8, 2), (8, 3), (8, 7), (8, 8), (8, 15), (8, 16), (8, 18), (8, 23),
    (9, 2), (9, 17), (9, 18), (9, 24),
    (10, 7), (10, 9), (10, 19), (10, 20), (10, 26),
    (11, 3), (11, 10), (11, 21), (11, 22), (11, 29),
    (12, 23), (12, 24),
    (13, 6), (13, 7), (13, 9), (13, 19), (13, 25), (13, 26), (13, 27),
    (14, 1), (14, 13), (14, 28),
    (15, 5), (15, 6), (15, 29);

INSERT INTO SUPPLIER_PRODUCT(Product_ID, Supplier_ID)
VALUES
    (1, 1), (1, 3),
    (2, 1), (2, 9), (2, 19), (2, 23),
    (3, 1), (3, 3),
    (4, 1), (4, 4), (4, 20), (4, 23),
    (5, 1), (5, 20), (5, 26),
    (6, 1), (6, 20),
    (7, 2), (7, 28),
    (8, 3), (8, 7),
    (9, 2), (9, 28),
    (10, 3), (10, 6),
    (11, 3), (11, 6),
    (12, 6), (12, 23),
    (13, 5), (13, 12), (13, 23),
    (14, 5), (14, 23),
    (15, 5), (15, 28),
    (16, 4), (16, 9),
    (17, 3), (17, 9),
    (18, 9), (18, 28),
    (19, 10), (19, 11), (19, 23),
    (20, 11), (20, 23), 
    (21, 10), (21, 11), (21, 23),
    (22, 28), (22, 29),
    (23, 20), (23, 23),
    (24, 3), (24, 20), (24, 29),
    (25, 19), (25, 21), (25, 23),
    (26, 19), (26, 21),
    (27, 19), (27, 21), (27, 23),
    (28, 12), (28, 27),
    (29, 13), (29, 27),
    (30, 12), (30, 13),
    (31, 3), (31, 14),
    (32, 14), (32, 23),
    (33, 14), (33, 28), 
    (34, 8), (34, 15), (34, 22),
    (35, 15), (35, 22),
    (36, 8), (36, 15),
    (37, 17), (37, 28),
    (38, 17),
    (39, 17),
    (40, 3), (40, 16),
    (41, 3), (41, 16),
    (42, 16),
    (43, 3), (43, 18),
    (44, 3), (44, 8), (44, 18),
    (45, 25), (45, 28),
    (46, 3), (47, 23), (48, 4), (49, 26), (50, 23), (51, 28), (52, 3), (53, 3), (54, 23),
    (55, 3), (56, 3), (57, 23), (58, 28), (59, 28), (60, 4), (61, 3), (62, 28),
    (63, 23), (64, 3), (65, 28), (66, 3), (67, 23), (68, 23), (69, 23), (70, 3),
    (71, 27), (72, 12),(73, 3), (74, 14), (75, 28), (76, 23), (77, 22), (78, 22), (79, 3),
    (80, 23), (81, 28), (82, 3), (83, 17), (84, 3), (85, 3), (86, 28), (87, 3), (88, 3), (89, 28);

CALL INSERT_ENERGY_RECORD(5, '2025-10-31', 'Grid electricity', 9350, 1, NULL);
CALL INSERT_ENERGY_RECORD(6, '2025-10-31', 'Natural gas', 21830, 1, NULL);
CALL INSERT_WATER_RECORD(7, '2025-10-31', 'Municipal water', 23, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(8, '2025-10-31', 'Municipal water', 86, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(9, '2025-10-31', 'Cardboard', 255, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(10, '2025-10-31', 'Food scraps', 560, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(11, '2025-10-31', 'Mixed waste', 1340, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(12, '2025-10-31', 'Unsold bread', 390, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(13, '2025-10-31', 'Grid electricity emissions', 4207.5, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(14, '2025-10-31', 'Natural gas emissions', 3929.4, 1, NULL);
CALL INSERT_ENERGY_RECORD(158, '2025-11-30', 'Grid electricity', 10630, 1, NULL);
CALL INSERT_ENERGY_RECORD(159, '2025-11-30', 'Natural gas', 23740, 1, NULL);
CALL INSERT_WATER_RECORD(160, '2025-11-30', 'Municipal water', 23, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(161, '2025-11-30', 'Municipal water', 88, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(162, '2025-11-30', 'Cardboard', 255, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(163, '2025-11-30', 'Food scraps', 530, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(164, '2025-11-30', 'Mixed waste', 1315, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(165, '2025-11-30', 'Unsold bread', 385, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(166, '2025-11-30', 'Grid electricity emissions', 4783.5, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(167, '2025-11-30', 'Natural gas emissions', 4273.2, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(305, '2025-12-10', 'Van delivery emissions', 9.45, 1, NULL);
CALL INSERT_ENERGY_RECORD(309, '2025-12-31', 'Grid electricity', 10590, 1, NULL);
CALL INSERT_ENERGY_RECORD(310, '2025-12-31', 'Natural gas', 27830, 1, NULL);
CALL INSERT_WATER_RECORD(311, '2025-12-31', 'Municipal water', 22, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(312, '2025-12-31', 'Municipal water', 82, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(313, '2025-12-31', 'Cardboard', 260, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(314, '2025-12-31', 'Food scraps', 540, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(315, '2025-12-31', 'Mixed waste', 1305, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(316, '2025-12-31', 'Unsold bread', 405, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(317, '2025-12-31', 'Grid electricity emissions', 4765.5, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(318, '2025-12-31', 'Natural gas emissions', 5009.4, 1, NULL);
CALL INSERT_ENERGY_RECORD(461, '2026-01-31', 'Grid electricity', 10950, 1, NULL);
CALL INSERT_ENERGY_RECORD(462, '2026-01-31', 'Natural gas', 28270, 1, NULL);
CALL INSERT_WATER_RECORD(463, '2026-01-31', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(464, '2026-01-31', 'Municipal water', 89, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(465, '2026-01-31', 'Cardboard', 245, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(466, '2026-01-31', 'Food scraps', 530, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(467, '2026-01-31', 'Mixed waste', 1275, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(468, '2026-01-31', 'Unsold bread', 390, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(469, '2026-01-31', 'Grid electricity emissions', 4927.5, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(470, '2026-01-31', 'Natural gas emissions', 5088.6, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(613, '2026-02-21', 'Van delivery emissions', 0.84, 1, NULL);
CALL INSERT_ENERGY_RECORD(616, '2026-02-28', 'Grid electricity', 10680, 1, NULL);
CALL INSERT_ENERGY_RECORD(617, '2026-02-28', 'Natural gas', 27230, 1, NULL);
CALL INSERT_WATER_RECORD(618, '2026-02-28', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(619, '2026-02-28', 'Municipal water', 82, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(620, '2026-02-28', 'Cardboard', 250, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(621, '2026-02-28', 'Food scraps', 540, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(622, '2026-02-28', 'Mixed waste', 1395, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(623, '2026-02-28', 'Unsold bread', 390, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(624, '2026-02-28', 'Grid electricity emissions', 4806, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(625, '2026-02-28', 'Natural gas emissions', 4901.4, 1, NULL);
CALL INSERT_ENERGY_RECORD(768, '2026-03-31', 'Grid electricity', 10160, 1, NULL);
CALL INSERT_ENERGY_RECORD(769, '2026-03-31', 'Natural gas', 23500, 1, NULL);
CALL INSERT_WATER_RECORD(770, '2026-03-31', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(771, '2026-03-31', 'Municipal water', 82, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(772, '2026-03-31', 'Cardboard', 255, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(773, '2026-03-31', 'Food scraps', 510, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(774, '2026-03-31', 'Mixed waste', 1315, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(775, '2026-03-31', 'Unsold bread', 405, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(776, '2026-03-31', 'Grid electricity emissions', 4572, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(777, '2026-03-31', 'Natural gas emissions', 4230, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(915, '2026-04-26', 'Van delivery emissions', 0.5, 1, NULL);
CALL INSERT_ENERGY_RECORD(916, '2026-04-30', 'Grid electricity', 9160, 1, NULL);
CALL INSERT_ENERGY_RECORD(917, '2026-04-30', 'Natural gas', 21520, 1, NULL);
CALL INSERT_WATER_RECORD(918, '2026-04-30', 'Municipal water', 22, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(919, '2026-04-30', 'Municipal water', 88, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(920, '2026-04-30', 'Cardboard', 240, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(921, '2026-04-30', 'Food scraps', 510, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(922, '2026-04-30', 'Mixed waste', 1310, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(923, '2026-04-30', 'Unsold bread', 400, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(924, '2026-04-30', 'Grid electricity emissions', 4122, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(925, '2026-04-30', 'Natural gas emissions', 3873.6, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1064, '2026-05-13', 'Van delivery emissions', 15.13, 1, NULL);
CALL INSERT_ENERGY_RECORD(1074, '2026-05-31', 'Grid electricity', 9370, 1, NULL);
CALL INSERT_ENERGY_RECORD(1075, '2026-05-31', 'Natural gas', 18560, 1, NULL);
CALL INSERT_WATER_RECORD(1076, '2026-05-31', 'Municipal water', 22, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1077, '2026-05-31', 'Municipal water', 90, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1078, '2026-05-31', 'Cardboard', 240, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1079, '2026-05-31', 'Food scraps', 545, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1080, '2026-05-31', 'Mixed waste', 1110, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(1081, '2026-05-31', 'Unsold bread', 360, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1082, '2026-05-31', 'Grid electricity emissions', 4216.5, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1083, '2026-05-31', 'Natural gas emissions', 3340.8, 1, NULL);
CALL INSERT_ENERGY_RECORD(1225, '2026-06-30', 'Grid electricity', 10110, 1, NULL);
CALL INSERT_ENERGY_RECORD(1226, '2026-06-30', 'Natural gas', 18990, 1, NULL);
CALL INSERT_WATER_RECORD(1227, '2026-06-30', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1228, '2026-06-30', 'Municipal water', 81, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1229, '2026-06-30', 'Cardboard', 235, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1230, '2026-06-30', 'Food scraps', 545, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1231, '2026-06-30', 'Mixed waste', 1170, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(1232, '2026-06-30', 'Unsold bread', 370, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1233, '2026-06-30', 'Grid electricity emissions', 4549.5, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1234, '2026-06-30', 'Natural gas emissions', 3418.2, 1, NULL);
CALL INSERT_ENERGY_RECORD(1382, '2026-07-31', 'Grid electricity', 10360, 1, NULL);
CALL INSERT_ENERGY_RECORD(1383, '2026-07-31', 'Natural gas', 18370, 1, NULL);
CALL INSERT_WATER_RECORD(1384, '2026-07-31', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1385, '2026-07-31', 'Municipal water', 88, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1386, '2026-07-31', 'Cardboard', 245, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1387, '2026-07-31', 'Food scraps', 545, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1388, '2026-07-31', 'Mixed waste', 1050, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(1389, '2026-07-31', 'Unsold bread', 405, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1390, '2026-07-31', 'Grid electricity emissions', 4662, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1391, '2026-07-31', 'Natural gas emissions', 3306.6, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1530, '2026-08-22', 'Truck freight emissions', 94.5, 1, NULL);
CALL INSERT_ENERGY_RECORD(1532, '2026-08-31', 'Grid electricity', 10200, 1, NULL);
CALL INSERT_ENERGY_RECORD(1533, '2026-08-31', 'Natural gas', 18240, 1, NULL);
CALL INSERT_WATER_RECORD(1534, '2026-08-31', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1535, '2026-08-31', 'Municipal water', 85, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1536, '2026-08-31', 'Cardboard', 260, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1537, '2026-08-31', 'Food scraps', 535, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1538, '2026-08-31', 'Mixed waste', 1105, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(1539, '2026-08-31', 'Unsold bread', 395, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1540, '2026-08-31', 'Grid electricity emissions', 4590, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1541, '2026-08-31', 'Natural gas emissions', 3283.2, 1, NULL);
CALL INSERT_ENERGY_RECORD(1686, '2026-09-30', 'Grid electricity', 10040, 1, NULL);
CALL INSERT_ENERGY_RECORD(1687, '2026-09-30', 'Natural gas', 20310, 1, NULL);
CALL INSERT_WATER_RECORD(1688, '2026-09-30', 'Municipal water', 21, 1, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1689, '2026-09-30', 'Municipal water', 82, 1, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1690, '2026-09-30', 'Cardboard', 255, 1, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1691, '2026-09-30', 'Food scraps', 500, 1, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1692, '2026-09-30', 'Mixed waste', 1015, 1, 'Reduce landfill waste by 30%', 'Landfill');
CALL INSERT_WASTE_RECORD(1693, '2026-09-30', 'Unsold bread', 350, 1, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1694, '2026-09-30', 'Grid electricity emissions', 4518, 1, NULL);
CALL INSERT_EMISSIONS_RECORD(1695, '2026-09-30', 'Natural gas emissions', 3655.8, 1, NULL);
CALL INSERT_ENERGY_RECORD(15, '2025-10-31', 'Grid electricity', 29490, 2, NULL);
CALL INSERT_ENERGY_RECORD(16, '2025-10-31', 'Natural gas', 39320, 2, NULL);
CALL INSERT_ENERGY_RECORD(17, '2025-10-31', 'Solar', 3790, 2, NULL);
CALL INSERT_WATER_RECORD(18, '2025-10-31', 'Municipal water', 189, 2, 'Cut water use to 4 L per litre of beer', 38, 'Cleaning');
CALL INSERT_WATER_RECORD(19, '2025-10-31', 'Municipal water', 666, 2, 'Cut water use to 4 L per litre of beer', 100, 'Production');
CALL INSERT_WASTE_RECORD(20, '2025-10-31', 'Glass', 925, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(21, '2025-10-31', 'Mixed waste', 1130, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(22, '2025-10-31', 'Spent grain', 8445, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(23, '2025-10-31', 'Grid electricity emissions', 13270.5, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(24, '2025-10-31', 'Natural gas emissions', 7077.6, 2, NULL);
CALL INSERT_ENERGY_RECORD(168, '2025-11-30', 'Grid electricity', 29520, 2, NULL);
CALL INSERT_ENERGY_RECORD(169, '2025-11-30', 'Natural gas', 46280, 2, NULL);
CALL INSERT_ENERGY_RECORD(170, '2025-11-30', 'Solar', 2500, 2, NULL);
CALL INSERT_WATER_RECORD(171, '2025-11-30', 'Municipal water', 175, 2, 'Cut water use to 4 L per litre of beer', 35, 'Cleaning');
CALL INSERT_WATER_RECORD(172, '2025-11-30', 'Municipal water', 662, 2, 'Cut water use to 4 L per litre of beer', 99, 'Production');
CALL INSERT_WASTE_RECORD(173, '2025-11-30', 'Glass', 925, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(174, '2025-11-30', 'Mixed waste', 1165, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(175, '2025-11-30', 'Spent grain', 7555, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(176, '2025-11-30', 'Grid electricity emissions', 13284, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(177, '2025-11-30', 'Natural gas emissions', 8330.4, 2, NULL);
CALL INSERT_ENERGY_RECORD(319, '2025-12-31', 'Grid electricity', 32550, 2, NULL);
CALL INSERT_ENERGY_RECORD(320, '2025-12-31', 'Natural gas', 49660, 2, NULL);
CALL INSERT_ENERGY_RECORD(321, '2025-12-31', 'Solar', 1700, 2, NULL);
CALL INSERT_WATER_RECORD(322, '2025-12-31', 'Municipal water', 187, 2, 'Cut water use to 4 L per litre of beer', 37, 'Cleaning');
CALL INSERT_WATER_RECORD(323, '2025-12-31', 'Municipal water', 627, 2, 'Cut water use to 4 L per litre of beer', 94, 'Production');
CALL INSERT_WASTE_RECORD(324, '2025-12-31', 'Glass', 900, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(325, '2025-12-31', 'Mixed waste', 1210, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(326, '2025-12-31', 'Spent grain', 8770, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(327, '2025-12-31', 'Grid electricity emissions', 14647.5, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(328, '2025-12-31', 'Natural gas emissions', 8938.8, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(460, '2026-01-26', 'Van delivery emissions', 12, 2, NULL);
CALL INSERT_ENERGY_RECORD(471, '2026-01-31', 'Grid electricity', 31760, 2, NULL);
CALL INSERT_ENERGY_RECORD(472, '2026-01-31', 'Natural gas', 53720, 2, NULL);
CALL INSERT_ENERGY_RECORD(473, '2026-01-31', 'Solar', 2060, 2, NULL);
CALL INSERT_WATER_RECORD(474, '2026-01-31', 'Municipal water', 170, 2, 'Cut water use to 4 L per litre of beer', 34, 'Cleaning');
CALL INSERT_WATER_RECORD(475, '2026-01-31', 'Municipal water', 660, 2, 'Cut water use to 4 L per litre of beer', 99, 'Production');
CALL INSERT_WASTE_RECORD(476, '2026-01-31', 'Glass', 955, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(477, '2026-01-31', 'Mixed waste', 1255, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(478, '2026-01-31', 'Spent grain', 8735, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(479, '2026-01-31', 'Grid electricity emissions', 14292, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(480, '2026-01-31', 'Natural gas emissions', 9669.6, 2, NULL);
CALL INSERT_ENERGY_RECORD(626, '2026-02-28', 'Grid electricity', 32080, 2, NULL);
CALL INSERT_ENERGY_RECORD(627, '2026-02-28', 'Natural gas', 48180, 2, NULL);
CALL INSERT_ENERGY_RECORD(628, '2026-02-28', 'Solar', 3160, 2, NULL);
CALL INSERT_WATER_RECORD(629, '2026-02-28', 'Municipal water', 176, 2, 'Cut water use to 4 L per litre of beer', 35, 'Cleaning');
CALL INSERT_WATER_RECORD(630, '2026-02-28', 'Municipal water', 652, 2, 'Cut water use to 4 L per litre of beer', 98, 'Production');
CALL INSERT_WASTE_RECORD(631, '2026-02-28', 'Glass', 880, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(632, '2026-02-28', 'Mixed waste', 1115, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(633, '2026-02-28', 'Spent grain', 7765, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(634, '2026-02-28', 'Grid electricity emissions', 14436, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(635, '2026-02-28', 'Natural gas emissions', 8672.4, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(766, '2026-03-25', 'Truck freight emissions', 316.05, 2, NULL);
CALL INSERT_ENERGY_RECORD(778, '2026-03-31', 'Grid electricity', 30970, 2, NULL);
CALL INSERT_ENERGY_RECORD(779, '2026-03-31', 'Natural gas', 46860, 2, NULL);
CALL INSERT_ENERGY_RECORD(780, '2026-03-31', 'Solar', 4690, 2, NULL);
CALL INSERT_WATER_RECORD(781, '2026-03-31', 'Municipal water', 185, 2, 'Cut water use to 4 L per litre of beer', 37, 'Cleaning');
CALL INSERT_WATER_RECORD(782, '2026-03-31', 'Municipal water', 652, 2, 'Cut water use to 4 L per litre of beer', 98, 'Production');
CALL INSERT_WASTE_RECORD(783, '2026-03-31', 'Glass', 960, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(784, '2026-03-31', 'Mixed waste', 1225, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(785, '2026-03-31', 'Spent grain', 8375, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(786, '2026-03-31', 'Grid electricity emissions', 13936.5, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(787, '2026-03-31', 'Natural gas emissions', 8434.8, 2, NULL);
CALL INSERT_ENERGY_RECORD(926, '2026-04-30', 'Grid electricity', 27750, 2, NULL);
CALL INSERT_ENERGY_RECORD(927, '2026-04-30', 'Natural gas', 41640, 2, NULL);
CALL INSERT_ENERGY_RECORD(928, '2026-04-30', 'Solar', 5940, 2, NULL);
CALL INSERT_WATER_RECORD(929, '2026-04-30', 'Municipal water', 171, 2, 'Cut water use to 4 L per litre of beer', 34, 'Cleaning');
CALL INSERT_WATER_RECORD(930, '2026-04-30', 'Municipal water', 637, 2, 'Cut water use to 4 L per litre of beer', 96, 'Production');
CALL INSERT_WASTE_RECORD(931, '2026-04-30', 'Glass', 980, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(932, '2026-04-30', 'Mixed waste', 1140, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(933, '2026-04-30', 'Spent grain', 7965, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(934, '2026-04-30', 'Grid electricity emissions', 12487.5, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(935, '2026-04-30', 'Natural gas emissions', 7495.2, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1073, '2026-05-24', 'Rail freight emissions', 665, 2, NULL);
CALL INSERT_ENERGY_RECORD(1084, '2026-05-31', 'Grid electricity', 28640, 2, NULL);
CALL INSERT_ENERGY_RECORD(1085, '2026-05-31', 'Natural gas', 38050, 2, NULL);
CALL INSERT_ENERGY_RECORD(1086, '2026-05-31', 'Solar', 6580, 2, NULL);
CALL INSERT_WATER_RECORD(1087, '2026-05-31', 'Municipal water', 190, 2, 'Cut water use to 4 L per litre of beer', 38, 'Cleaning');
CALL INSERT_WATER_RECORD(1088, '2026-05-31', 'Municipal water', 626, 2, 'Cut water use to 4 L per litre of beer', 94, 'Production');
CALL INSERT_WASTE_RECORD(1089, '2026-05-31', 'Glass', 895, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1090, '2026-05-31', 'Mixed waste', 1280, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1091, '2026-05-31', 'Spent grain', 8470, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1092, '2026-05-31', 'Grid electricity emissions', 12888, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1093, '2026-05-31', 'Natural gas emissions', 6849, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1224, '2026-06-24', 'Truck freight emissions', 1018.5, 2, NULL);
CALL INSERT_ENERGY_RECORD(1235, '2026-06-30', 'Grid electricity', 29960, 2, NULL);
CALL INSERT_ENERGY_RECORD(1236, '2026-06-30', 'Natural gas', 36240, 2, NULL);
CALL INSERT_ENERGY_RECORD(1237, '2026-06-30', 'Solar', 7010, 2, NULL);
CALL INSERT_WATER_RECORD(1238, '2026-06-30', 'Municipal water', 208, 2, 'Cut water use to 4 L per litre of beer', 42, 'Cleaning');
CALL INSERT_WATER_RECORD(1239, '2026-06-30', 'Municipal water', 767, 2, 'Cut water use to 4 L per litre of beer', 115, 'Production');
CALL INSERT_WASTE_RECORD(1240, '2026-06-30', 'Glass', 895, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1241, '2026-06-30', 'Mixed waste', 1160, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1242, '2026-06-30', 'Spent grain', 8510, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1243, '2026-06-30', 'Grid electricity emissions', 13482, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1244, '2026-06-30', 'Natural gas emissions', 6523.2, 2, NULL);
CALL INSERT_ENERGY_RECORD(1392, '2026-07-31', 'Grid electricity', 29790, 2, NULL);
CALL INSERT_ENERGY_RECORD(1393, '2026-07-31', 'Natural gas', 34430, 2, NULL);
CALL INSERT_ENERGY_RECORD(1394, '2026-07-31', 'Solar', 6900, 2, NULL);
CALL INSERT_WATER_RECORD(1395, '2026-07-31', 'Municipal water', 190, 2, 'Cut water use to 4 L per litre of beer', 38, 'Cleaning');
CALL INSERT_WATER_RECORD(1396, '2026-07-31', 'Municipal water', 770, 2, 'Cut water use to 4 L per litre of beer', 116, 'Production');
CALL INSERT_WASTE_RECORD(1397, '2026-07-31', 'Glass', 1025, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1398, '2026-07-31', 'Mixed waste', 1170, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1399, '2026-07-31', 'Spent grain', 7625, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1400, '2026-07-31', 'Grid electricity emissions', 13405.5, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1401, '2026-07-31', 'Natural gas emissions', 6197.4, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1531, '2026-08-23', 'Truck freight emissions', 378, 2, NULL);
CALL INSERT_ENERGY_RECORD(1542, '2026-08-31', 'Grid electricity', 31600, 2, NULL);
CALL INSERT_ENERGY_RECORD(1543, '2026-08-31', 'Natural gas', 35450, 2, NULL);
CALL INSERT_ENERGY_RECORD(1544, '2026-08-31', 'Solar', 6230, 2, NULL);
CALL INSERT_WATER_RECORD(1545, '2026-08-31', 'Municipal water', 193, 2, 'Cut water use to 4 L per litre of beer', 39, 'Cleaning');
CALL INSERT_WATER_RECORD(1546, '2026-08-31', 'Municipal water', 700, 2, 'Cut water use to 4 L per litre of beer', 105, 'Production');
CALL INSERT_WASTE_RECORD(1547, '2026-08-31', 'Glass', 950, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1548, '2026-08-31', 'Mixed waste', 1245, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1549, '2026-08-31', 'Spent grain', 8735, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1550, '2026-08-31', 'Grid electricity emissions', 14220, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1551, '2026-08-31', 'Natural gas emissions', 6381, 2, NULL);
CALL INSERT_ENERGY_RECORD(1696, '2026-09-30', 'Grid electricity', 28210, 2, NULL);
CALL INSERT_ENERGY_RECORD(1697, '2026-09-30', 'Natural gas', 40090, 2, NULL);
CALL INSERT_ENERGY_RECORD(1698, '2026-09-30', 'Solar', 5020, 2, NULL);
CALL INSERT_WATER_RECORD(1699, '2026-09-30', 'Municipal water', 172, 2, 'Cut water use to 4 L per litre of beer', 34, 'Cleaning');
CALL INSERT_WATER_RECORD(1700, '2026-09-30', 'Municipal water', 656, 2, 'Cut water use to 4 L per litre of beer', 98, 'Production');
CALL INSERT_WASTE_RECORD(1701, '2026-09-30', 'Glass', 910, 2, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1702, '2026-09-30', 'Mixed waste', 1140, 2, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1703, '2026-09-30', 'Spent grain', 7560, 2, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1704, '2026-09-30', 'Grid electricity emissions', 12694.5, 2, NULL);
CALL INSERT_EMISSIONS_RECORD(1705, '2026-09-30', 'Natural gas emissions', 7216.2, 2, NULL);
CALL INSERT_ENERGY_RECORD(25, '2025-10-31', 'Grid electricity', 12490, 3, NULL);
CALL INSERT_ENERGY_RECORD(26, '2025-10-31', 'Natural gas', 5910, 3, NULL);
CALL INSERT_ENERGY_RECORD(27, '2025-10-31', 'Solar', 1920, 3, NULL);
CALL INSERT_WATER_RECORD(28, '2025-10-31', 'Municipal water', 15, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(29, '2025-10-31', 'Municipal water', 207, 3, NULL, 58, 'Production');
CALL INSERT_WASTE_RECORD(30, '2025-10-31', 'Cardboard', 320, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(31, '2025-10-31', 'Fabric offcuts', 685, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(32, '2025-10-31', 'Fabric offcuts', 610, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(33, '2025-10-31', 'Grid electricity emissions', 5620.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(34, '2025-10-31', 'Natural gas emissions', 1063.8, 3, NULL);
CALL INSERT_ENERGY_RECORD(178, '2025-11-30', 'Grid electricity', 13280, 3, NULL);
CALL INSERT_ENERGY_RECORD(179, '2025-11-30', 'Natural gas', 7510, 3, NULL);
CALL INSERT_ENERGY_RECORD(180, '2025-11-30', 'Solar', 1210, 3, NULL);
CALL INSERT_WATER_RECORD(181, '2025-11-30', 'Municipal water', 16, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(182, '2025-11-30', 'Municipal water', 214, 3, NULL, 60, 'Production');
CALL INSERT_WASTE_RECORD(183, '2025-11-30', 'Cardboard', 295, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(184, '2025-11-30', 'Fabric offcuts', 760, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(185, '2025-11-30', 'Fabric offcuts', 640, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(186, '2025-11-30', 'Grid electricity emissions', 5976, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(187, '2025-11-30', 'Natural gas emissions', 1351.8, 3, NULL);
CALL INSERT_ENERGY_RECORD(329, '2025-12-31', 'Grid electricity', 13860, 3, NULL);
CALL INSERT_ENERGY_RECORD(330, '2025-12-31', 'Natural gas', 10020, 3, NULL);
CALL INSERT_ENERGY_RECORD(331, '2025-12-31', 'Solar', 920, 3, NULL);
CALL INSERT_WATER_RECORD(332, '2025-12-31', 'Municipal water', 15, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(333, '2025-12-31', 'Municipal water', 199, 3, NULL, 56, 'Production');
CALL INSERT_WASTE_RECORD(334, '2025-12-31', 'Cardboard', 280, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(335, '2025-12-31', 'Fabric offcuts', 745, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(336, '2025-12-31', 'Fabric offcuts', 640, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(337, '2025-12-31', 'Grid electricity emissions', 6237, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(338, '2025-12-31', 'Natural gas emissions', 1803.6, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(455, '2026-01-07', 'Truck freight emissions', 94.5, 3, NULL);
CALL INSERT_ENERGY_RECORD(481, '2026-01-31', 'Grid electricity', 12870, 3, NULL);
CALL INSERT_ENERGY_RECORD(482, '2026-01-31', 'Natural gas', 10080, 3, NULL);
CALL INSERT_ENERGY_RECORD(483, '2026-01-31', 'Solar', 1080, 3, NULL);
CALL INSERT_WATER_RECORD(484, '2026-01-31', 'Municipal water', 16, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(485, '2026-01-31', 'Municipal water', 216, 3, NULL, 60, 'Production');
CALL INSERT_WASTE_RECORD(486, '2026-01-31', 'Cardboard', 305, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(487, '2026-01-31', 'Fabric offcuts', 700, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(488, '2026-01-31', 'Fabric offcuts', 615, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(489, '2026-01-31', 'Grid electricity emissions', 5791.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(490, '2026-01-31', 'Natural gas emissions', 1814.4, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(614, '2026-02-22', 'Air freight emissions', 840, 3, NULL);
CALL INSERT_ENERGY_RECORD(636, '2026-02-28', 'Grid electricity', 12740, 3, NULL);
CALL INSERT_ENERGY_RECORD(637, '2026-02-28', 'Natural gas', 8950, 3, NULL);
CALL INSERT_ENERGY_RECORD(638, '2026-02-28', 'Solar', 1600, 3, NULL);
CALL INSERT_WATER_RECORD(639, '2026-02-28', 'Municipal water', 15, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(640, '2026-02-28', 'Municipal water', 199, 3, NULL, 56, 'Production');
CALL INSERT_WASTE_RECORD(641, '2026-02-28', 'Cardboard', 305, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(642, '2026-02-28', 'Fabric offcuts', 705, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(643, '2026-02-28', 'Fabric offcuts', 680, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(644, '2026-02-28', 'Grid electricity emissions', 5733, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(645, '2026-02-28', 'Natural gas emissions', 1611, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(764, '2026-03-23', 'Rail freight emissions', 115, 3, NULL);
CALL INSERT_ENERGY_RECORD(788, '2026-03-31', 'Grid electricity', 12670, 3, NULL);
CALL INSERT_ENERGY_RECORD(789, '2026-03-31', 'Natural gas', 7800, 3, NULL);
CALL INSERT_ENERGY_RECORD(790, '2026-03-31', 'Solar', 2400, 3, NULL);
CALL INSERT_WATER_RECORD(791, '2026-03-31', 'Municipal water', 16, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(792, '2026-03-31', 'Municipal water', 209, 3, NULL, 59, 'Production');
CALL INSERT_WASTE_RECORD(793, '2026-03-31', 'Cardboard', 290, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(794, '2026-03-31', 'Fabric offcuts', 740, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(795, '2026-03-31', 'Fabric offcuts', 660, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(796, '2026-03-31', 'Grid electricity emissions', 5701.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(797, '2026-03-31', 'Natural gas emissions', 1404, 3, NULL);
CALL INSERT_ENERGY_RECORD(936, '2026-04-30', 'Grid electricity', 11910, 3, NULL);
CALL INSERT_ENERGY_RECORD(937, '2026-04-30', 'Natural gas', 5910, 3, NULL);
CALL INSERT_ENERGY_RECORD(938, '2026-04-30', 'Solar', 3140, 3, NULL);
CALL INSERT_WATER_RECORD(939, '2026-04-30', 'Municipal water', 15, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(940, '2026-04-30', 'Municipal water', 199, 3, NULL, 56, 'Production');
CALL INSERT_WASTE_RECORD(941, '2026-04-30', 'Cardboard', 300, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(942, '2026-04-30', 'Fabric offcuts', 670, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(943, '2026-04-30', 'Fabric offcuts', 630, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(944, '2026-04-30', 'Grid electricity emissions', 5359.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(945, '2026-04-30', 'Natural gas emissions', 1063.8, 3, NULL);
CALL INSERT_ENERGY_RECORD(1094, '2026-05-31', 'Grid electricity', 11370, 3, NULL);
CALL INSERT_ENERGY_RECORD(1095, '2026-05-31', 'Natural gas', 4910, 3, NULL);
CALL INSERT_ENERGY_RECORD(1096, '2026-05-31', 'Solar', 3500, 3, NULL);
CALL INSERT_WATER_RECORD(1097, '2026-05-31', 'Municipal water', 15, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1098, '2026-05-31', 'Municipal water', 213, 3, NULL, 60, 'Production');
CALL INSERT_WASTE_RECORD(1099, '2026-05-31', 'Cardboard', 300, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1100, '2026-05-31', 'Fabric offcuts', 755, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1101, '2026-05-31', 'Fabric offcuts', 620, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1102, '2026-05-31', 'Grid electricity emissions', 5116.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1103, '2026-05-31', 'Natural gas emissions', 883.8, 3, NULL);
CALL INSERT_ENERGY_RECORD(1245, '2026-06-30', 'Grid electricity', 11930, 3, NULL);
CALL INSERT_ENERGY_RECORD(1246, '2026-06-30', 'Natural gas', 4520, 3, NULL);
CALL INSERT_ENERGY_RECORD(1247, '2026-06-30', 'Solar', 3500, 3, NULL);
CALL INSERT_WATER_RECORD(1248, '2026-06-30', 'Municipal water', 14, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1249, '2026-06-30', 'Municipal water', 203, 3, NULL, 57, 'Production');
CALL INSERT_WASTE_RECORD(1250, '2026-06-30', 'Cardboard', 280, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1251, '2026-06-30', 'Fabric offcuts', 770, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1252, '2026-06-30', 'Fabric offcuts', 610, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1253, '2026-06-30', 'Grid electricity emissions', 5368.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1254, '2026-06-30', 'Natural gas emissions', 813.6, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1373, '2026-07-05', 'Air freight emissions', 720, 3, NULL);
CALL INSERT_ENERGY_RECORD(1402, '2026-07-31', 'Grid electricity', 12980, 3, NULL);
CALL INSERT_ENERGY_RECORD(1403, '2026-07-31', 'Natural gas', 4290, 3, NULL);
CALL INSERT_ENERGY_RECORD(1404, '2026-07-31', 'Solar', 3680, 3, NULL);
CALL INSERT_WATER_RECORD(1405, '2026-07-31', 'Municipal water', 15, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1406, '2026-07-31', 'Municipal water', 203, 3, NULL, 57, 'Production');
CALL INSERT_WASTE_RECORD(1407, '2026-07-31', 'Cardboard', 305, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1408, '2026-07-31', 'Fabric offcuts', 750, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1409, '2026-07-31', 'Fabric offcuts', 630, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1410, '2026-07-31', 'Grid electricity emissions', 5841, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1411, '2026-07-31', 'Natural gas emissions', 772.2, 3, NULL);
CALL INSERT_ENERGY_RECORD(1552, '2026-08-31', 'Grid electricity', 12530, 3, NULL);
CALL INSERT_ENERGY_RECORD(1553, '2026-08-31', 'Natural gas', 4370, 3, NULL);
CALL INSERT_ENERGY_RECORD(1554, '2026-08-31', 'Solar', 3330, 3, NULL);
CALL INSERT_WATER_RECORD(1555, '2026-08-31', 'Municipal water', 14, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1556, '2026-08-31', 'Municipal water', 204, 3, NULL, 57, 'Production');
CALL INSERT_WASTE_RECORD(1557, '2026-08-31', 'Cardboard', 320, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1558, '2026-08-31', 'Fabric offcuts', 675, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1559, '2026-08-31', 'Fabric offcuts', 615, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1560, '2026-08-31', 'Grid electricity emissions', 5638.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1561, '2026-08-31', 'Natural gas emissions', 786.6, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1685, '2026-09-26', 'Truck freight emissions', 230, 3, NULL);
CALL INSERT_ENERGY_RECORD(1706, '2026-09-30', 'Grid electricity', 11910, 3, NULL);
CALL INSERT_ENERGY_RECORD(1707, '2026-09-30', 'Natural gas', 5010, 3, NULL);
CALL INSERT_ENERGY_RECORD(1708, '2026-09-30', 'Solar', 2700, 3, NULL);
CALL INSERT_WATER_RECORD(1709, '2026-09-30', 'Municipal water', 14, 3, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1710, '2026-09-30', 'Municipal water', 204, 3, NULL, 57, 'Production');
CALL INSERT_WASTE_RECORD(1711, '2026-09-30', 'Cardboard', 325, 3, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1712, '2026-09-30', 'Fabric offcuts', 775, 3, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1713, '2026-09-30', 'Fabric offcuts', 600, 3, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1714, '2026-09-30', 'Grid electricity emissions', 5359.5, 3, NULL);
CALL INSERT_EMISSIONS_RECORD(1715, '2026-09-30', 'Natural gas emissions', 901.8, 3, NULL);
CALL INSERT_ENERGY_RECORD(35, '2025-10-31', 'Grid electricity', 21670, 4, NULL);
CALL INSERT_ENERGY_RECORD(36, '2025-10-31', 'Natural gas', 14880, 4, NULL);
CALL INSERT_WATER_RECORD(37, '2025-10-31', 'Municipal water', 41, 4, NULL, 25, 'Cooling');
CALL INSERT_WATER_RECORD(38, '2025-10-31', 'Municipal water', 100, 4, NULL, 20, 'Production');
CALL INSERT_WASTE_RECORD(39, '2025-10-31', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(40, '2025-10-31', 'Mixed waste', 425, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(41, '2025-10-31', 'Paper trimmings', 2890, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(42, '2025-10-31', 'Grid electricity emissions', 9751.5, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(43, '2025-10-31', 'Natural gas emissions', 2678.4, 4, NULL);
CALL INSERT_ENERGY_RECORD(188, '2025-11-30', 'Grid electricity', 23220, 4, NULL);
CALL INSERT_ENERGY_RECORD(189, '2025-11-30', 'Natural gas', 17150, 4, NULL);
CALL INSERT_WATER_RECORD(190, '2025-11-30', 'Municipal water', 42, 4, NULL, 25, 'Cooling');
CALL INSERT_WATER_RECORD(191, '2025-11-30', 'Municipal water', 96, 4, NULL, 19, 'Production');
CALL INSERT_WASTE_RECORD(192, '2025-11-30', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(193, '2025-11-30', 'Mixed waste', 425, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(194, '2025-11-30', 'Paper trimmings', 2975, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(195, '2025-11-30', 'Grid electricity emissions', 10449, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(196, '2025-11-30', 'Natural gas emissions', 3087, 4, NULL);
CALL INSERT_ENERGY_RECORD(339, '2025-12-31', 'Grid electricity', 23210, 4, NULL);
CALL INSERT_ENERGY_RECORD(340, '2025-12-31', 'Natural gas', 21580, 4, NULL);
CALL INSERT_WATER_RECORD(341, '2025-12-31', 'Municipal water', 42, 4, NULL, 25, 'Cooling');
CALL INSERT_WATER_RECORD(342, '2025-12-31', 'Municipal water', 92, 4, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(343, '2025-12-31', 'Ink and solvent waste', 60, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(344, '2025-12-31', 'Mixed waste', 400, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(345, '2025-12-31', 'Paper trimmings', 3125, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(346, '2025-12-31', 'Grid electricity emissions', 10444.5, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(347, '2025-12-31', 'Natural gas emissions', 3884.4, 4, NULL);
CALL INSERT_ENERGY_RECORD(491, '2026-01-31', 'Grid electricity', 24300, 4, NULL);
CALL INSERT_ENERGY_RECORD(492, '2026-01-31', 'Natural gas', 21800, 4, NULL);
CALL INSERT_WATER_RECORD(493, '2026-01-31', 'Municipal water', 41, 4, NULL, 25, 'Cooling');
CALL INSERT_WATER_RECORD(494, '2026-01-31', 'Municipal water', 92, 4, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(495, '2026-01-31', 'Ink and solvent waste', 65, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(496, '2026-01-31', 'Mixed waste', 425, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(497, '2026-01-31', 'Paper trimmings', 3075, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(498, '2026-01-31', 'Grid electricity emissions', 10935, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(499, '2026-01-31', 'Natural gas emissions', 3924, 4, NULL);
CALL INSERT_ENERGY_RECORD(646, '2026-02-28', 'Grid electricity', 22560, 4, NULL);
CALL INSERT_ENERGY_RECORD(647, '2026-02-28', 'Natural gas', 20650, 4, NULL);
CALL INSERT_WATER_RECORD(648, '2026-02-28', 'Municipal water', 38, 4, NULL, 23, 'Cooling');
CALL INSERT_WATER_RECORD(649, '2026-02-28', 'Municipal water', 96, 4, NULL, 19, 'Production');
CALL INSERT_WASTE_RECORD(650, '2026-02-28', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(651, '2026-02-28', 'Mixed waste', 405, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(652, '2026-02-28', 'Paper trimmings', 3310, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(653, '2026-02-28', 'Grid electricity emissions', 10152, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(654, '2026-02-28', 'Natural gas emissions', 3717, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(763, '2026-03-17', 'Truck freight emissions', 168, 4, NULL);
CALL INSERT_ENERGY_RECORD(798, '2026-03-31', 'Grid electricity', 22050, 4, NULL);
CALL INSERT_ENERGY_RECORD(799, '2026-03-31', 'Natural gas', 17490, 4, NULL);
CALL INSERT_WATER_RECORD(800, '2026-03-31', 'Municipal water', 38, 4, NULL, 23, 'Cooling');
CALL INSERT_WATER_RECORD(801, '2026-03-31', 'Municipal water', 99, 4, NULL, 20, 'Production');
CALL INSERT_WASTE_RECORD(802, '2026-03-31', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(803, '2026-03-31', 'Mixed waste', 390, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(804, '2026-03-31', 'Paper trimmings', 3055, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(805, '2026-03-31', 'Grid electricity emissions', 9922.5, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(806, '2026-03-31', 'Natural gas emissions', 3148.2, 4, NULL);
CALL INSERT_ENERGY_RECORD(946, '2026-04-30', 'Grid electricity', 21580, 4, NULL);
CALL INSERT_ENERGY_RECORD(947, '2026-04-30', 'Natural gas', 15900, 4, NULL);
CALL INSERT_WATER_RECORD(948, '2026-04-30', 'Municipal water', 41, 4, NULL, 25, 'Cooling');
CALL INSERT_WATER_RECORD(949, '2026-04-30', 'Municipal water', 91, 4, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(950, '2026-04-30', 'Ink and solvent waste', 60, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(951, '2026-04-30', 'Mixed waste', 405, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(952, '2026-04-30', 'Paper trimmings', 3015, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(953, '2026-04-30', 'Grid electricity emissions', 9711, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(954, '2026-04-30', 'Natural gas emissions', 2862, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1069, '2026-05-23', 'Truck freight emissions', 396.9, 4, NULL);
CALL INSERT_ENERGY_RECORD(1104, '2026-05-31', 'Grid electricity', 20880, 4, NULL);
CALL INSERT_ENERGY_RECORD(1105, '2026-05-31', 'Natural gas', 14240, 4, NULL);
CALL INSERT_WATER_RECORD(1106, '2026-05-31', 'Municipal water', 42, 4, NULL, 25, 'Cooling');
CALL INSERT_WATER_RECORD(1107, '2026-05-31', 'Municipal water', 94, 4, NULL, 19, 'Production');
CALL INSERT_WASTE_RECORD(1108, '2026-05-31', 'Ink and solvent waste', 60, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(1109, '2026-05-31', 'Mixed waste', 400, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1110, '2026-05-31', 'Paper trimmings', 2910, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1111, '2026-05-31', 'Grid electricity emissions', 9396, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1112, '2026-05-31', 'Natural gas emissions', 2563.2, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1220, '2026-06-12', 'Truck freight emissions', 40.6, 4, NULL);
CALL INSERT_ENERGY_RECORD(1255, '2026-06-30', 'Grid electricity', 21670, 4, NULL);
CALL INSERT_ENERGY_RECORD(1256, '2026-06-30', 'Natural gas', 12530, 4, NULL);
CALL INSERT_WATER_RECORD(1257, '2026-06-30', 'Municipal water', 47, 4, NULL, 28, 'Cooling');
CALL INSERT_WATER_RECORD(1258, '2026-06-30', 'Municipal water', 95, 4, NULL, 19, 'Production');
CALL INSERT_WASTE_RECORD(1259, '2026-06-30', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(1260, '2026-06-30', 'Mixed waste', 440, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1261, '2026-06-30', 'Paper trimmings', 2945, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1262, '2026-06-30', 'Grid electricity emissions', 9751.5, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1263, '2026-06-30', 'Natural gas emissions', 2255.4, 4, NULL);
CALL INSERT_ENERGY_RECORD(1412, '2026-07-31', 'Grid electricity', 21380, 4, NULL);
CALL INSERT_ENERGY_RECORD(1413, '2026-07-31', 'Natural gas', 12620, 4, NULL);
CALL INSERT_WATER_RECORD(1414, '2026-07-31', 'Municipal water', 46, 4, NULL, 28, 'Cooling');
CALL INSERT_WATER_RECORD(1415, '2026-07-31', 'Municipal water', 90, 4, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(1416, '2026-07-31', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(1417, '2026-07-31', 'Mixed waste', 380, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1418, '2026-07-31', 'Paper trimmings', 3150, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1419, '2026-07-31', 'Grid electricity emissions', 9621, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1420, '2026-07-31', 'Natural gas emissions', 2271.6, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1528, '2026-08-08', 'Van delivery emissions', 5, 4, NULL);
CALL INSERT_ENERGY_RECORD(1562, '2026-08-31', 'Grid electricity', 23320, 4, NULL);
CALL INSERT_ENERGY_RECORD(1563, '2026-08-31', 'Natural gas', 12990, 4, NULL);
CALL INSERT_WATER_RECORD(1564, '2026-08-31', 'Municipal water', 46, 4, NULL, 28, 'Cooling');
CALL INSERT_WATER_RECORD(1565, '2026-08-31', 'Municipal water', 92, 4, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(1566, '2026-08-31', 'Ink and solvent waste', 55, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(1567, '2026-08-31', 'Mixed waste', 395, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1568, '2026-08-31', 'Paper trimmings', 3235, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1569, '2026-08-31', 'Grid electricity emissions', 10494, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1570, '2026-08-31', 'Natural gas emissions', 2338.2, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1682, '2026-09-18', 'Truck freight emissions', 48, 4, NULL);
CALL INSERT_ENERGY_RECORD(1716, '2026-09-30', 'Grid electricity', 20670, 4, NULL);
CALL INSERT_ENERGY_RECORD(1717, '2026-09-30', 'Natural gas', 13910, 4, NULL);
CALL INSERT_WATER_RECORD(1718, '2026-09-30', 'Municipal water', 38, 4, NULL, 23, 'Cooling');
CALL INSERT_WATER_RECORD(1719, '2026-09-30', 'Municipal water', 91, 4, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(1720, '2026-09-30', 'Ink and solvent waste', 65, 4, NULL, 'Hazardous disposal');
CALL INSERT_WASTE_RECORD(1721, '2026-09-30', 'Mixed waste', 405, 4, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1722, '2026-09-30', 'Paper trimmings', 3155, 4, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1723, '2026-09-30', 'Grid electricity emissions', 9301.5, 4, NULL);
CALL INSERT_EMISSIONS_RECORD(1724, '2026-09-30', 'Natural gas emissions', 2503.8, 4, NULL);
CALL INSERT_ENERGY_RECORD(44, '2025-10-31', 'Grid electricity', 14590, 5, NULL);
CALL INSERT_ENERGY_RECORD(45, '2025-10-31', 'Natural gas', 7300, 5, NULL);
CALL INSERT_ENERGY_RECORD(46, '2025-10-31', 'Solar', 2120, 5, NULL);
CALL INSERT_WATER_RECORD(47, '2025-10-31', 'Groundwater', 37, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(48, '2025-10-31', 'Municipal water', 13, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(49, '2025-10-31', 'Mixed waste', 660, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(50, '2025-10-31', 'Sawdust', 950, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(51, '2025-10-31', 'Wood offcuts', 2775, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(52, '2025-10-31', 'Grid electricity emissions', 6565.5, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(53, '2025-10-31', 'Natural gas emissions', 1314, 5, NULL);
CALL INSERT_ENERGY_RECORD(197, '2025-11-30', 'Grid electricity', 14720, 5, NULL);
CALL INSERT_ENERGY_RECORD(198, '2025-11-30', 'Natural gas', 8740, 5, NULL);
CALL INSERT_ENERGY_RECORD(199, '2025-11-30', 'Solar', 1430, 5, NULL);
CALL INSERT_WATER_RECORD(200, '2025-11-30', 'Groundwater', 35, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(201, '2025-11-30', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(202, '2025-11-30', 'Mixed waste', 620, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(203, '2025-11-30', 'Sawdust', 855, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(204, '2025-11-30', 'Wood offcuts', 2685, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(205, '2025-11-30', 'Grid electricity emissions', 6624, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(206, '2025-11-30', 'Natural gas emissions', 1573.2, 5, NULL);
CALL INSERT_ENERGY_RECORD(348, '2025-12-31', 'Grid electricity', 15700, 5, NULL);
CALL INSERT_ENERGY_RECORD(349, '2025-12-31', 'Natural gas', 11640, 5, NULL);
CALL INSERT_ENERGY_RECORD(350, '2025-12-31', 'Solar', 1020, 5, NULL);
CALL INSERT_WATER_RECORD(351, '2025-12-31', 'Groundwater', 36, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(352, '2025-12-31', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(353, '2025-12-31', 'Mixed waste', 700, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(354, '2025-12-31', 'Sawdust', 915, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(355, '2025-12-31', 'Wood offcuts', 2705, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(356, '2025-12-31', 'Grid electricity emissions', 7065, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(357, '2025-12-31', 'Natural gas emissions', 2095.2, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(456, '2026-01-13', 'Truck freight emissions', 66.15, 5, 'Reduce shipping emissions by 25%');
CALL INSERT_ENERGY_RECORD(500, '2026-01-31', 'Grid electricity', 16140, 5, NULL);
CALL INSERT_ENERGY_RECORD(501, '2026-01-31', 'Natural gas', 12060, 5, NULL);
CALL INSERT_ENERGY_RECORD(502, '2026-01-31', 'Solar', 1150, 5, NULL);
CALL INSERT_WATER_RECORD(503, '2026-01-31', 'Groundwater', 35, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(504, '2026-01-31', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(505, '2026-01-31', 'Mixed waste', 700, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(506, '2026-01-31', 'Sawdust', 955, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(507, '2026-01-31', 'Wood offcuts', 2665, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(508, '2026-01-31', 'Grid electricity emissions', 7263, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(509, '2026-01-31', 'Natural gas emissions', 2170.8, 5, NULL);
CALL INSERT_ENERGY_RECORD(655, '2026-02-28', 'Grid electricity', 14510, 5, NULL);
CALL INSERT_ENERGY_RECORD(656, '2026-02-28', 'Natural gas', 10560, 5, NULL);
CALL INSERT_ENERGY_RECORD(657, '2026-02-28', 'Solar', 1740, 5, NULL);
CALL INSERT_WATER_RECORD(658, '2026-02-28', 'Groundwater', 36, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(659, '2026-02-28', 'Municipal water', 13, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(660, '2026-02-28', 'Mixed waste', 625, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(661, '2026-02-28', 'Sawdust', 900, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(662, '2026-02-28', 'Wood offcuts', 2620, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(663, '2026-02-28', 'Grid electricity emissions', 6529.5, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(664, '2026-02-28', 'Natural gas emissions', 1900.8, 5, NULL);
CALL INSERT_ENERGY_RECORD(807, '2026-03-31', 'Grid electricity', 13420, 5, NULL);
CALL INSERT_ENERGY_RECORD(808, '2026-03-31', 'Natural gas', 8760, 5, NULL);
CALL INSERT_ENERGY_RECORD(809, '2026-03-31', 'Solar', 2650, 5, NULL);
CALL INSERT_WATER_RECORD(810, '2026-03-31', 'Groundwater', 36, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(811, '2026-03-31', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(812, '2026-03-31', 'Mixed waste', 630, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(813, '2026-03-31', 'Sawdust', 830, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(814, '2026-03-31', 'Wood offcuts', 2800, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(815, '2026-03-31', 'Grid electricity emissions', 6039, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(816, '2026-03-31', 'Natural gas emissions', 1576.8, 5, NULL);
CALL INSERT_ENERGY_RECORD(955, '2026-04-30', 'Grid electricity', 13070, 5, NULL);
CALL INSERT_ENERGY_RECORD(956, '2026-04-30', 'Natural gas', 7210, 5, NULL);
CALL INSERT_ENERGY_RECORD(957, '2026-04-30', 'Solar', 3540, 5, NULL);
CALL INSERT_WATER_RECORD(958, '2026-04-30', 'Groundwater', 34, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(959, '2026-04-30', 'Municipal water', 11, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(960, '2026-04-30', 'Mixed waste', 610, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(961, '2026-04-30', 'Sawdust', 865, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(962, '2026-04-30', 'Wood offcuts', 2675, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(963, '2026-04-30', 'Grid electricity emissions', 5881.5, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(964, '2026-04-30', 'Natural gas emissions', 1297.8, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1065, '2026-05-13', 'Van delivery emissions', 19, 5, 'Reduce shipping emissions by 25%');
CALL INSERT_EMISSIONS_RECORD(1066, '2026-05-16', 'Rail freight emissions', 787.5, 5, 'Reduce shipping emissions by 25%');
CALL INSERT_ENERGY_RECORD(1113, '2026-05-31', 'Grid electricity', 14190, 5, NULL);
CALL INSERT_ENERGY_RECORD(1114, '2026-05-31', 'Natural gas', 5830, 5, NULL);
CALL INSERT_ENERGY_RECORD(1115, '2026-05-31', 'Solar', 3760, 5, NULL);
CALL INSERT_WATER_RECORD(1116, '2026-05-31', 'Groundwater', 37, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(1117, '2026-05-31', 'Municipal water', 11, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1118, '2026-05-31', 'Mixed waste', 685, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1119, '2026-05-31', 'Sawdust', 925, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1120, '2026-05-31', 'Wood offcuts', 2415, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1121, '2026-05-31', 'Grid electricity emissions', 6385.5, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1122, '2026-05-31', 'Natural gas emissions', 1049.4, 5, NULL);
CALL INSERT_ENERGY_RECORD(1264, '2026-06-30', 'Grid electricity', 14390, 5, NULL);
CALL INSERT_ENERGY_RECORD(1265, '2026-06-30', 'Natural gas', 5040, 5, NULL);
CALL INSERT_ENERGY_RECORD(1266, '2026-06-30', 'Solar', 3920, 5, NULL);
CALL INSERT_WATER_RECORD(1267, '2026-06-30', 'Groundwater', 35, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(1268, '2026-06-30', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1269, '2026-06-30', 'Mixed waste', 630, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1270, '2026-06-30', 'Sawdust', 970, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1271, '2026-06-30', 'Wood offcuts', 2650, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1272, '2026-06-30', 'Grid electricity emissions', 6475.5, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1273, '2026-06-30', 'Natural gas emissions', 907.2, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1374, '2026-07-05', 'Rail freight emissions', 260, 5, 'Reduce shipping emissions by 25%');
CALL INSERT_EMISSIONS_RECORD(1376, '2026-07-08', 'Truck freight emissions', 643.13, 5, 'Reduce shipping emissions by 25%');
CALL INSERT_ENERGY_RECORD(1421, '2026-07-31', 'Grid electricity', 14360, 5, NULL);
CALL INSERT_ENERGY_RECORD(1422, '2026-07-31', 'Natural gas', 4950, 5, NULL);
CALL INSERT_ENERGY_RECORD(1423, '2026-07-31', 'Solar', 3900, 5, NULL);
CALL INSERT_WATER_RECORD(1424, '2026-07-31', 'Groundwater', 35, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(1425, '2026-07-31', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1426, '2026-07-31', 'Mixed waste', 615, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1427, '2026-07-31', 'Sawdust', 970, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1428, '2026-07-31', 'Wood offcuts', 2555, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1429, '2026-07-31', 'Grid electricity emissions', 6462, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1430, '2026-07-31', 'Natural gas emissions', 891, 5, NULL);
CALL INSERT_ENERGY_RECORD(1571, '2026-08-31', 'Grid electricity', 14740, 5, NULL);
CALL INSERT_ENERGY_RECORD(1572, '2026-08-31', 'Natural gas', 5070, 5, NULL);
CALL INSERT_ENERGY_RECORD(1573, '2026-08-31', 'Solar', 3700, 5, NULL);
CALL INSERT_WATER_RECORD(1574, '2026-08-31', 'Groundwater', 35, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(1575, '2026-08-31', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1576, '2026-08-31', 'Mixed waste', 645, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1577, '2026-08-31', 'Sawdust', 880, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1578, '2026-08-31', 'Wood offcuts', 2515, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1579, '2026-08-31', 'Grid electricity emissions', 6633, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1580, '2026-08-31', 'Natural gas emissions', 912.6, 5, NULL);
CALL INSERT_ENERGY_RECORD(1725, '2026-09-30', 'Grid electricity', 14520, 5, NULL);
CALL INSERT_ENERGY_RECORD(1726, '2026-09-30', 'Natural gas', 5990, 5, NULL);
CALL INSERT_ENERGY_RECORD(1727, '2026-09-30', 'Solar', 2790, 5, NULL);
CALL INSERT_WATER_RECORD(1728, '2026-09-30', 'Groundwater', 33, 5, NULL, 0, 'Production');
CALL INSERT_WATER_RECORD(1729, '2026-09-30', 'Municipal water', 12, 5, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1730, '2026-09-30', 'Mixed waste', 675, 5, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1731, '2026-09-30', 'Sawdust', 830, 5, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1732, '2026-09-30', 'Wood offcuts', 2675, 5, NULL, 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1733, '2026-09-30', 'Grid electricity emissions', 6534, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(1734, '2026-09-30', 'Natural gas emissions', 1078.2, 5, NULL);
CALL INSERT_EMISSIONS_RECORD(4, '2025-10-20', 'Truck freight emissions', 191.25, 6, NULL);
CALL INSERT_ENERGY_RECORD(54, '2025-10-31', 'Grid electricity', 52780, 6, NULL);
CALL INSERT_ENERGY_RECORD(55, '2025-10-31', 'Natural gas', 71250, 6, NULL);
CALL INSERT_WATER_RECORD(56, '2025-10-31', 'Municipal water', 643, 6, NULL, 64, 'Cleaning');
CALL INSERT_WATER_RECORD(57, '2025-10-31', 'Municipal water', 1494, 6, NULL, 149, 'Production');
CALL INSERT_WASTE_RECORD(58, '2025-10-31', 'Cardboard and plastic', 1100, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(59, '2025-10-31', 'Mixed waste', 1945, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(60, '2025-10-31', 'Spoiled product', 865, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(61, '2025-10-31', 'Whey', 40385, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(62, '2025-10-31', 'Grid electricity emissions', 23751, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(63, '2025-10-31', 'Natural gas emissions', 12825, 6, NULL);
CALL INSERT_ENERGY_RECORD(207, '2025-11-30', 'Grid electricity', 55550, 6, NULL);
CALL INSERT_ENERGY_RECORD(208, '2025-11-30', 'Natural gas', 76860, 6, NULL);
CALL INSERT_WATER_RECORD(209, '2025-11-30', 'Municipal water', 638, 6, NULL, 64, 'Cleaning');
CALL INSERT_WATER_RECORD(210, '2025-11-30', 'Municipal water', 1515, 6, NULL, 152, 'Production');
CALL INSERT_WASTE_RECORD(211, '2025-11-30', 'Cardboard and plastic', 1135, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(212, '2025-11-30', 'Mixed waste', 2005, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(213, '2025-11-30', 'Spoiled product', 835, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(214, '2025-11-30', 'Whey', 43815, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(215, '2025-11-30', 'Grid electricity emissions', 24997.5, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(216, '2025-11-30', 'Natural gas emissions', 13834.8, 6, NULL);
CALL INSERT_ENERGY_RECORD(358, '2025-12-31', 'Grid electricity', 59320, 6, NULL);
CALL INSERT_ENERGY_RECORD(359, '2025-12-31', 'Natural gas', 79810, 6, NULL);
CALL INSERT_WATER_RECORD(360, '2025-12-31', 'Municipal water', 596, 6, NULL, 60, 'Cleaning');
CALL INSERT_WATER_RECORD(361, '2025-12-31', 'Municipal water', 1402, 6, NULL, 140, 'Production');
CALL INSERT_WASTE_RECORD(362, '2025-12-31', 'Cardboard and plastic', 1170, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(363, '2025-12-31', 'Mixed waste', 1920, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(364, '2025-12-31', 'Spoiled product', 875, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(365, '2025-12-31', 'Whey', 40845, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(366, '2025-12-31', 'Grid electricity emissions', 26694, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(367, '2025-12-31', 'Natural gas emissions', 14365.8, 6, NULL);
CALL INSERT_ENERGY_RECORD(510, '2026-01-31', 'Grid electricity', 55610, 6, NULL);
CALL INSERT_ENERGY_RECORD(511, '2026-01-31', 'Natural gas', 79970, 6, NULL);
CALL INSERT_WATER_RECORD(512, '2026-01-31', 'Municipal water', 615, 6, NULL, 62, 'Cleaning');
CALL INSERT_WATER_RECORD(513, '2026-01-31', 'Municipal water', 1498, 6, NULL, 150, 'Production');
CALL INSERT_WASTE_RECORD(514, '2026-01-31', 'Cardboard and plastic', 1190, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(515, '2026-01-31', 'Mixed waste', 1765, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(516, '2026-01-31', 'Spoiled product', 940, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(517, '2026-01-31', 'Whey', 42415, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(518, '2026-01-31', 'Grid electricity emissions', 25024.5, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(519, '2026-01-31', 'Natural gas emissions', 14394.6, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(607, '2026-02-04', 'Truck freight emissions', 283.5, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(609, '2026-02-11', 'Truck freight emissions', 202.5, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(611, '2026-02-17', 'Refrigerant leak', 392.2, 6, NULL);
CALL INSERT_ENERGY_RECORD(665, '2026-02-28', 'Grid electricity', 55900, 6, NULL);
CALL INSERT_ENERGY_RECORD(666, '2026-02-28', 'Natural gas', 76080, 6, NULL);
CALL INSERT_WATER_RECORD(667, '2026-02-28', 'Municipal water', 608, 6, NULL, 61, 'Cleaning');
CALL INSERT_WATER_RECORD(668, '2026-02-28', 'Municipal water', 1496, 6, NULL, 150, 'Production');
CALL INSERT_WASTE_RECORD(669, '2026-02-28', 'Cardboard and plastic', 1125, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(670, '2026-02-28', 'Mixed waste', 1865, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(671, '2026-02-28', 'Spoiled product', 895, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(672, '2026-02-28', 'Whey', 40610, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(673, '2026-02-28', 'Grid electricity emissions', 25155, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(674, '2026-02-28', 'Natural gas emissions', 13694.4, 6, NULL);
CALL INSERT_ENERGY_RECORD(817, '2026-03-31', 'Grid electricity', 51560, 6, NULL);
CALL INSERT_ENERGY_RECORD(818, '2026-03-31', 'Natural gas', 75450, 6, NULL);
CALL INSERT_WATER_RECORD(819, '2026-03-31', 'Municipal water', 601, 6, NULL, 60, 'Cleaning');
CALL INSERT_WATER_RECORD(820, '2026-03-31', 'Municipal water', 1422, 6, NULL, 142, 'Production');
CALL INSERT_WASTE_RECORD(821, '2026-03-31', 'Cardboard and plastic', 1120, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(822, '2026-03-31', 'Mixed waste', 2035, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(823, '2026-03-31', 'Spoiled product', 950, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(824, '2026-03-31', 'Whey', 39920, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(825, '2026-03-31', 'Grid electricity emissions', 23202, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(826, '2026-03-31', 'Natural gas emissions', 13581, 6, NULL);
CALL INSERT_ENERGY_RECORD(965, '2026-04-30', 'Grid electricity', 52260, 6, NULL);
CALL INSERT_ENERGY_RECORD(966, '2026-04-30', 'Natural gas', 64950, 6, NULL);
CALL INSERT_WATER_RECORD(967, '2026-04-30', 'Municipal water', 625, 6, NULL, 62, 'Cleaning');
CALL INSERT_WATER_RECORD(968, '2026-04-30', 'Municipal water', 1500, 6, NULL, 150, 'Production');
CALL INSERT_WASTE_RECORD(969, '2026-04-30', 'Cardboard and plastic', 1150, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(970, '2026-04-30', 'Mixed waste', 1825, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(971, '2026-04-30', 'Spoiled product', 895, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(972, '2026-04-30', 'Whey', 39085, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(973, '2026-04-30', 'Grid electricity emissions', 23517, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(974, '2026-04-30', 'Natural gas emissions', 11691, 6, NULL);
CALL INSERT_ENERGY_RECORD(1123, '2026-05-31', 'Grid electricity', 49430, 6, NULL);
CALL INSERT_ENERGY_RECORD(1124, '2026-05-31', 'Natural gas', 65750, 6, NULL);
CALL INSERT_WATER_RECORD(1125, '2026-05-31', 'Municipal water', 632, 6, NULL, 63, 'Cleaning');
CALL INSERT_WATER_RECORD(1126, '2026-05-31', 'Municipal water', 1452, 6, NULL, 145, 'Production');
CALL INSERT_WASTE_RECORD(1127, '2026-05-31', 'Cardboard and plastic', 1100, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1128, '2026-05-31', 'Mixed waste', 1835, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1129, '2026-05-31', 'Spoiled product', 955, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1130, '2026-05-31', 'Whey', 41320, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1131, '2026-05-31', 'Grid electricity emissions', 22243.5, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1132, '2026-05-31', 'Natural gas emissions', 11835, 6, NULL);
CALL INSERT_ENERGY_RECORD(1274, '2026-06-30', 'Grid electricity', 51670, 6, NULL);
CALL INSERT_ENERGY_RECORD(1275, '2026-06-30', 'Natural gas', 60010, 6, NULL);
CALL INSERT_WATER_RECORD(1276, '2026-06-30', 'Municipal water', 585, 6, NULL, 58, 'Cleaning');
CALL INSERT_WATER_RECORD(1277, '2026-06-30', 'Municipal water', 1418, 6, NULL, 142, 'Production');
CALL INSERT_WASTE_RECORD(1278, '2026-06-30', 'Cardboard and plastic', 1095, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1279, '2026-06-30', 'Mixed waste', 1800, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1280, '2026-06-30', 'Spoiled product', 845, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1281, '2026-06-30', 'Whey', 40685, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1282, '2026-06-30', 'Grid electricity emissions', 23251.5, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1283, '2026-06-30', 'Natural gas emissions', 10801.8, 6, NULL);
CALL INSERT_ENERGY_RECORD(1431, '2026-07-31', 'Grid electricity', 51880, 6, NULL);
CALL INSERT_ENERGY_RECORD(1432, '2026-07-31', 'Natural gas', 61060, 6, NULL);
CALL INSERT_WATER_RECORD(1433, '2026-07-31', 'Municipal water', 607, 6, NULL, 61, 'Cleaning');
CALL INSERT_WATER_RECORD(1434, '2026-07-31', 'Municipal water', 1518, 6, NULL, 152, 'Production');
CALL INSERT_WASTE_RECORD(1435, '2026-07-31', 'Cardboard and plastic', 1060, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1436, '2026-07-31', 'Mixed waste', 1900, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1437, '2026-07-31', 'Spoiled product', 885, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1438, '2026-07-31', 'Whey', 39170, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1439, '2026-07-31', 'Grid electricity emissions', 23346, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1440, '2026-07-31', 'Natural gas emissions', 10990.8, 6, NULL);
CALL INSERT_ENERGY_RECORD(1581, '2026-08-31', 'Grid electricity', 53360, 6, NULL);
CALL INSERT_ENERGY_RECORD(1582, '2026-08-31', 'Natural gas', 61360, 6, NULL);
CALL INSERT_WATER_RECORD(1583, '2026-08-31', 'Municipal water', 622, 6, NULL, 62, 'Cleaning');
CALL INSERT_WATER_RECORD(1584, '2026-08-31', 'Municipal water', 1449, 6, NULL, 145, 'Production');
CALL INSERT_WASTE_RECORD(1585, '2026-08-31', 'Cardboard and plastic', 1180, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1586, '2026-08-31', 'Mixed waste', 2010, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1587, '2026-08-31', 'Spoiled product', 960, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1588, '2026-08-31', 'Whey', 38805, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1589, '2026-08-31', 'Grid electricity emissions', 24012, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1590, '2026-08-31', 'Natural gas emissions', 11044.8, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1679, '2026-09-12', 'Truck freight emissions', 201.6, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1680, '2026-09-14', 'Van delivery emissions', 15, 6, NULL);
CALL INSERT_ENERGY_RECORD(1735, '2026-09-30', 'Grid electricity', 49860, 6, NULL);
CALL INSERT_ENERGY_RECORD(1736, '2026-09-30', 'Natural gas', 64520, 6, NULL);
CALL INSERT_WATER_RECORD(1737, '2026-09-30', 'Municipal water', 606, 6, NULL, 61, 'Cleaning');
CALL INSERT_WATER_RECORD(1738, '2026-09-30', 'Municipal water', 1535, 6, NULL, 154, 'Production');
CALL INSERT_WASTE_RECORD(1739, '2026-09-30', 'Cardboard and plastic', 1020, 6, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1740, '2026-09-30', 'Mixed waste', 1870, 6, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1741, '2026-09-30', 'Spoiled product', 920, 6, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1742, '2026-09-30', 'Whey', 39775, 6, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1743, '2026-09-30', 'Grid electricity emissions', 22437, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(1744, '2026-09-30', 'Natural gas emissions', 11613.6, 6, NULL);
CALL INSERT_EMISSIONS_RECORD(2, '2025-10-08', 'Van delivery emissions', 0.38, 7, NULL);
CALL INSERT_ENERGY_RECORD(64, '2025-10-31', 'Grid electricity', 8340, 7, NULL);
CALL INSERT_ENERGY_RECORD(65, '2025-10-31', 'Natural gas', 24660, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(66, '2025-10-31', 'Municipal water', 26, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(67, '2025-10-31', 'Municipal water', 19, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(68, '2025-10-31', 'Burlap sacks', 210, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(69, '2025-10-31', 'Coffee chaff', 430, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(70, '2025-10-31', 'Mixed waste', 355, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(71, '2025-10-31', 'Grid electricity emissions', 3753, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(72, '2025-10-31', 'Natural gas emissions', 4438.8, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(154, '2025-11-15', 'Ocean freight emissions', 3360, 7, NULL);
CALL INSERT_ENERGY_RECORD(217, '2025-11-30', 'Grid electricity', 8920, 7, NULL);
CALL INSERT_ENERGY_RECORD(218, '2025-11-30', 'Natural gas', 25810, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(219, '2025-11-30', 'Municipal water', 25, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(220, '2025-11-30', 'Municipal water', 18, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(221, '2025-11-30', 'Burlap sacks', 215, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(222, '2025-11-30', 'Coffee chaff', 460, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(223, '2025-11-30', 'Mixed waste', 380, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(224, '2025-11-30', 'Grid electricity emissions', 4014, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(225, '2025-11-30', 'Natural gas emissions', 4645.8, 7, NULL);
CALL INSERT_ENERGY_RECORD(368, '2025-12-31', 'Grid electricity', 9850, 7, NULL);
CALL INSERT_ENERGY_RECORD(369, '2025-12-31', 'Natural gas', 27850, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(370, '2025-12-31', 'Municipal water', 26, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(371, '2025-12-31', 'Municipal water', 19, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(372, '2025-12-31', 'Burlap sacks', 235, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(373, '2025-12-31', 'Coffee chaff', 480, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(374, '2025-12-31', 'Mixed waste', 380, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(375, '2025-12-31', 'Grid electricity emissions', 4432.5, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(376, '2025-12-31', 'Natural gas emissions', 5013, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(457, '2026-01-13', 'Ocean freight emissions', 1764, 7, NULL);
CALL INSERT_ENERGY_RECORD(520, '2026-01-31', 'Grid electricity', 9630, 7, NULL);
CALL INSERT_ENERGY_RECORD(521, '2026-01-31', 'Natural gas', 28750, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(522, '2026-01-31', 'Municipal water', 24, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(523, '2026-01-31', 'Municipal water', 18, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(524, '2026-01-31', 'Burlap sacks', 230, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(525, '2026-01-31', 'Coffee chaff', 415, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(526, '2026-01-31', 'Mixed waste', 395, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(527, '2026-01-31', 'Grid electricity emissions', 4333.5, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(528, '2026-01-31', 'Natural gas emissions', 5175, 7, NULL);
CALL INSERT_ENERGY_RECORD(675, '2026-02-28', 'Grid electricity', 9200, 7, NULL);
CALL INSERT_ENERGY_RECORD(676, '2026-02-28', 'Natural gas', 28560, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(677, '2026-02-28', 'Municipal water', 24, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(678, '2026-02-28', 'Municipal water', 17, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(679, '2026-02-28', 'Burlap sacks', 210, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(680, '2026-02-28', 'Coffee chaff', 475, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(681, '2026-02-28', 'Mixed waste', 410, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(682, '2026-02-28', 'Grid electricity emissions', 4140, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(683, '2026-02-28', 'Natural gas emissions', 5140.8, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(767, '2026-03-26', 'Truck freight emissions', 63, 7, NULL);
CALL INSERT_ENERGY_RECORD(827, '2026-03-31', 'Grid electricity', 8650, 7, NULL);
CALL INSERT_ENERGY_RECORD(828, '2026-03-31', 'Natural gas', 26250, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(829, '2026-03-31', 'Municipal water', 25, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(830, '2026-03-31', 'Municipal water', 17, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(831, '2026-03-31', 'Burlap sacks', 235, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(832, '2026-03-31', 'Coffee chaff', 450, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(833, '2026-03-31', 'Mixed waste', 355, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(834, '2026-03-31', 'Grid electricity emissions', 3892.5, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(835, '2026-03-31', 'Natural gas emissions', 4725, 7, NULL);
CALL INSERT_ENERGY_RECORD(975, '2026-04-30', 'Grid electricity', 8200, 7, NULL);
CALL INSERT_ENERGY_RECORD(976, '2026-04-30', 'Natural gas', 23360, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(977, '2026-04-30', 'Municipal water', 24, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(978, '2026-04-30', 'Municipal water', 18, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(979, '2026-04-30', 'Burlap sacks', 225, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(980, '2026-04-30', 'Coffee chaff', 485, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(981, '2026-04-30', 'Mixed waste', 405, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(982, '2026-04-30', 'Grid electricity emissions', 3690, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(983, '2026-04-30', 'Natural gas emissions', 4204.8, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(1070, '2026-05-23', 'Truck freight emissions', 3139.5, 7, NULL);
CALL INSERT_ENERGY_RECORD(1133, '2026-05-31', 'Grid electricity', 8240, 7, NULL);
CALL INSERT_ENERGY_RECORD(1134, '2026-05-31', 'Natural gas', 23910, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(1135, '2026-05-31', 'Municipal water', 25, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1136, '2026-05-31', 'Municipal water', 19, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1137, '2026-05-31', 'Burlap sacks', 230, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1138, '2026-05-31', 'Coffee chaff', 475, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1139, '2026-05-31', 'Mixed waste', 390, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1140, '2026-05-31', 'Grid electricity emissions', 3708, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(1141, '2026-05-31', 'Natural gas emissions', 4303.8, 7, NULL);
CALL INSERT_ENERGY_RECORD(1284, '2026-06-30', 'Grid electricity', 8580, 7, NULL);
CALL INSERT_ENERGY_RECORD(1285, '2026-06-30', 'Natural gas', 22790, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(1286, '2026-06-30', 'Municipal water', 26, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1287, '2026-06-30', 'Municipal water', 18, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1288, '2026-06-30', 'Burlap sacks', 210, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1289, '2026-06-30', 'Coffee chaff', 480, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1290, '2026-06-30', 'Mixed waste', 365, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1291, '2026-06-30', 'Grid electricity emissions', 3861, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(1292, '2026-06-30', 'Natural gas emissions', 4102.2, 7, NULL);
CALL INSERT_ENERGY_RECORD(1441, '2026-07-31', 'Grid electricity', 8660, 7, NULL);
CALL INSERT_ENERGY_RECORD(1442, '2026-07-31', 'Natural gas', 20850, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(1443, '2026-07-31', 'Municipal water', 26, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1444, '2026-07-31', 'Municipal water', 18, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1445, '2026-07-31', 'Burlap sacks', 230, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1446, '2026-07-31', 'Coffee chaff', 440, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1447, '2026-07-31', 'Mixed waste', 400, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1448, '2026-07-31', 'Grid electricity emissions', 3897, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(1449, '2026-07-31', 'Natural gas emissions', 3753, 7, NULL);
CALL INSERT_ENERGY_RECORD(1591, '2026-08-31', 'Grid electricity', 8800, 7, NULL);
CALL INSERT_ENERGY_RECORD(1592, '2026-08-31', 'Natural gas', 22350, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(1593, '2026-08-31', 'Municipal water', 24, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1594, '2026-08-31', 'Municipal water', 17, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1595, '2026-08-31', 'Burlap sacks', 210, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1596, '2026-08-31', 'Coffee chaff', 470, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1597, '2026-08-31', 'Mixed waste', 390, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1598, '2026-08-31', 'Grid electricity emissions', 3960, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(1599, '2026-08-31', 'Natural gas emissions', 4023, 7, NULL);
CALL INSERT_ENERGY_RECORD(1745, '2026-09-30', 'Grid electricity', 8130, 7, NULL);
CALL INSERT_ENERGY_RECORD(1746, '2026-09-30', 'Natural gas', 22070, 7, 'Cut roaster natural gas use by 15%');
CALL INSERT_WATER_RECORD(1747, '2026-09-30', 'Municipal water', 26, 7, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1748, '2026-09-30', 'Municipal water', 19, 7, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1749, '2026-09-30', 'Burlap sacks', 225, 7, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1750, '2026-09-30', 'Coffee chaff', 485, 7, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1751, '2026-09-30', 'Mixed waste', 395, 7, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1752, '2026-09-30', 'Grid electricity emissions', 3658.5, 7, NULL);
CALL INSERT_EMISSIONS_RECORD(1753, '2026-09-30', 'Natural gas emissions', 3972.6, 7, NULL);
CALL INSERT_ENERGY_RECORD(73, '2025-10-31', 'Grid electricity', 60220, 8, NULL);
CALL INSERT_ENERGY_RECORD(74, '2025-10-31', 'Natural gas', 12410, 8, NULL);
CALL INSERT_ENERGY_RECORD(75, '2025-10-31', 'Solar', 4720, 8, NULL);
CALL INSERT_WATER_RECORD(76, '2025-10-31', 'Municipal water', 135, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(77, '2025-10-31', 'Municipal water', 37, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(78, '2025-10-31', 'Cardboard', 4485, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(79, '2025-10-31', 'Food scraps', 3185, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(80, '2025-10-31', 'Mixed waste', 3755, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(81, '2025-10-31', 'Surplus food', 2745, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(82, '2025-10-31', 'Grid electricity emissions', 27099, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(83, '2025-10-31', 'Natural gas emissions', 2233.8, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(152, '2025-11-09', 'Refrigerant leak', 1255.04, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(153, '2025-11-14', 'Truck freight emissions', 338.63, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(156, '2025-11-18', 'Van delivery emissions', 0.27, 8, NULL);
CALL INSERT_ENERGY_RECORD(226, '2025-11-30', 'Grid electricity', 63780, 8, NULL);
CALL INSERT_ENERGY_RECORD(227, '2025-11-30', 'Natural gas', 15590, 8, NULL);
CALL INSERT_ENERGY_RECORD(228, '2025-11-30', 'Solar', 3280, 8, NULL);
CALL INSERT_WATER_RECORD(229, '2025-11-30', 'Municipal water', 144, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(230, '2025-11-30', 'Municipal water', 36, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(231, '2025-11-30', 'Cardboard', 4465, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(232, '2025-11-30', 'Food scraps', 3470, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(233, '2025-11-30', 'Mixed waste', 3715, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(234, '2025-11-30', 'Surplus food', 2515, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(235, '2025-11-30', 'Grid electricity emissions', 28701, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(236, '2025-11-30', 'Natural gas emissions', 2806.2, 8, NULL);
CALL INSERT_ENERGY_RECORD(377, '2025-12-31', 'Grid electricity', 64680, 8, NULL);
CALL INSERT_ENERGY_RECORD(378, '2025-12-31', 'Natural gas', 19280, 8, NULL);
CALL INSERT_ENERGY_RECORD(379, '2025-12-31', 'Solar', 2260, 8, NULL);
CALL INSERT_WATER_RECORD(380, '2025-12-31', 'Municipal water', 143, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(381, '2025-12-31', 'Municipal water', 33, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(382, '2025-12-31', 'Cardboard', 4540, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(383, '2025-12-31', 'Food scraps', 3600, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(384, '2025-12-31', 'Mixed waste', 3710, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(385, '2025-12-31', 'Surplus food', 2605, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(386, '2025-12-31', 'Grid electricity emissions', 29106, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(387, '2025-12-31', 'Natural gas emissions', 3470.4, 8, NULL);
CALL INSERT_ENERGY_RECORD(529, '2026-01-31', 'Grid electricity', 67740, 8, NULL);
CALL INSERT_ENERGY_RECORD(530, '2026-01-31', 'Natural gas', 20130, 8, NULL);
CALL INSERT_ENERGY_RECORD(531, '2026-01-31', 'Solar', 2820, 8, NULL);
CALL INSERT_WATER_RECORD(532, '2026-01-31', 'Municipal water', 145, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(533, '2026-01-31', 'Municipal water', 34, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(534, '2026-01-31', 'Cardboard', 5105, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(535, '2026-01-31', 'Food scraps', 3135, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(536, '2026-01-31', 'Mixed waste', 4180, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(537, '2026-01-31', 'Surplus food', 2485, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(538, '2026-01-31', 'Grid electricity emissions', 30483, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(539, '2026-01-31', 'Natural gas emissions', 3623.4, 8, NULL);
CALL INSERT_ENERGY_RECORD(684, '2026-02-28', 'Grid electricity', 66910, 8, NULL);
CALL INSERT_ENERGY_RECORD(685, '2026-02-28', 'Natural gas', 18300, 8, NULL);
CALL INSERT_ENERGY_RECORD(686, '2026-02-28', 'Solar', 4090, 8, NULL);
CALL INSERT_WATER_RECORD(687, '2026-02-28', 'Municipal water', 136, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(688, '2026-02-28', 'Municipal water', 34, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(689, '2026-02-28', 'Cardboard', 4445, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(690, '2026-02-28', 'Food scraps', 3670, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(691, '2026-02-28', 'Mixed waste', 4070, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(692, '2026-02-28', 'Surplus food', 2655, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(693, '2026-02-28', 'Grid electricity emissions', 30109.5, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(694, '2026-02-28', 'Natural gas emissions', 3294, 8, NULL);
CALL INSERT_ENERGY_RECORD(836, '2026-03-31', 'Grid electricity', 61200, 8, NULL);
CALL INSERT_ENERGY_RECORD(837, '2026-03-31', 'Natural gas', 14260, 8, NULL);
CALL INSERT_ENERGY_RECORD(838, '2026-03-31', 'Solar', 6110, 8, NULL);
CALL INSERT_WATER_RECORD(839, '2026-03-31', 'Municipal water', 135, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(840, '2026-03-31', 'Municipal water', 35, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(841, '2026-03-31', 'Cardboard', 4420, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(842, '2026-03-31', 'Food scraps', 3270, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(843, '2026-03-31', 'Mixed waste', 3650, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(844, '2026-03-31', 'Surplus food', 2580, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(845, '2026-03-31', 'Grid electricity emissions', 27540, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(846, '2026-03-31', 'Natural gas emissions', 2566.8, 8, NULL);
CALL INSERT_ENERGY_RECORD(984, '2026-04-30', 'Grid electricity', 59210, 8, NULL);
CALL INSERT_ENERGY_RECORD(985, '2026-04-30', 'Natural gas', 11560, 8, NULL);
CALL INSERT_ENERGY_RECORD(986, '2026-04-30', 'Solar', 7780, 8, NULL);
CALL INSERT_WATER_RECORD(987, '2026-04-30', 'Municipal water', 138, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(988, '2026-04-30', 'Municipal water', 34, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(989, '2026-04-30', 'Cardboard', 4570, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(990, '2026-04-30', 'Food scraps', 3370, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(991, '2026-04-30', 'Mixed waste', 3600, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(992, '2026-04-30', 'Surplus food', 2650, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(993, '2026-04-30', 'Grid electricity emissions', 26644.5, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(994, '2026-04-30', 'Natural gas emissions', 2080.8, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1071, '2026-05-23', 'Truck freight emissions', 42.53, 8, NULL);
CALL INSERT_ENERGY_RECORD(1142, '2026-05-31', 'Grid electricity', 57510, 8, NULL);
CALL INSERT_ENERGY_RECORD(1143, '2026-05-31', 'Natural gas', 9840, 8, NULL);
CALL INSERT_ENERGY_RECORD(1144, '2026-05-31', 'Solar', 8540, 8, NULL);
CALL INSERT_WATER_RECORD(1145, '2026-05-31', 'Municipal water', 146, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1146, '2026-05-31', 'Municipal water', 34, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1147, '2026-05-31', 'Cardboard', 4845, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1148, '2026-05-31', 'Food scraps', 3390, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1149, '2026-05-31', 'Mixed waste', 4000, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1150, '2026-05-31', 'Surplus food', 2475, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1151, '2026-05-31', 'Grid electricity emissions', 25879.5, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1152, '2026-05-31', 'Natural gas emissions', 1771.2, 8, NULL);
CALL INSERT_ENERGY_RECORD(1293, '2026-06-30', 'Grid electricity', 58570, 8, NULL);
CALL INSERT_ENERGY_RECORD(1294, '2026-06-30', 'Natural gas', 8680, 8, NULL);
CALL INSERT_ENERGY_RECORD(1295, '2026-06-30', 'Solar', 9420, 8, NULL);
CALL INSERT_WATER_RECORD(1296, '2026-06-30', 'Municipal water', 142, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1297, '2026-06-30', 'Municipal water', 42, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1298, '2026-06-30', 'Cardboard', 4955, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1299, '2026-06-30', 'Food scraps', 3430, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1300, '2026-06-30', 'Mixed waste', 4020, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1301, '2026-06-30', 'Surplus food', 2645, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1302, '2026-06-30', 'Grid electricity emissions', 26356.5, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1303, '2026-06-30', 'Natural gas emissions', 1562.4, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1372, '2026-07-04', 'Truck freight emissions', 2079, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1380, '2026-07-21', 'Refrigerant leak', 862.84, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1381, '2026-07-21', 'Truck freight emissions', 330.75, 8, NULL);
CALL INSERT_ENERGY_RECORD(1450, '2026-07-31', 'Grid electricity', 61850, 8, NULL);
CALL INSERT_ENERGY_RECORD(1451, '2026-07-31', 'Natural gas', 8550, 8, NULL);
CALL INSERT_ENERGY_RECORD(1452, '2026-07-31', 'Solar', 8680, 8, NULL);
CALL INSERT_WATER_RECORD(1453, '2026-07-31', 'Municipal water', 145, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1454, '2026-07-31', 'Municipal water', 40, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1455, '2026-07-31', 'Cardboard', 4755, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1456, '2026-07-31', 'Food scraps', 3600, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1457, '2026-07-31', 'Mixed waste', 4200, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1458, '2026-07-31', 'Surplus food', 2520, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1459, '2026-07-31', 'Grid electricity emissions', 27832.5, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1460, '2026-07-31', 'Natural gas emissions', 1539, 8, NULL);
CALL INSERT_ENERGY_RECORD(1600, '2026-08-31', 'Grid electricity', 62540, 8, NULL);
CALL INSERT_ENERGY_RECORD(1601, '2026-08-31', 'Natural gas', 8900, 8, NULL);
CALL INSERT_ENERGY_RECORD(1602, '2026-08-31', 'Solar', 7780, 8, NULL);
CALL INSERT_WATER_RECORD(1603, '2026-08-31', 'Municipal water', 138, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1604, '2026-08-31', 'Municipal water', 44, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1605, '2026-08-31', 'Cardboard', 4420, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1606, '2026-08-31', 'Food scraps', 3515, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1607, '2026-08-31', 'Mixed waste', 3730, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1608, '2026-08-31', 'Surplus food', 2805, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1609, '2026-08-31', 'Grid electricity emissions', 28143, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1610, '2026-08-31', 'Natural gas emissions', 1602, 8, NULL);
CALL INSERT_ENERGY_RECORD(1754, '2026-09-30', 'Grid electricity', 62160, 8, NULL);
CALL INSERT_ENERGY_RECORD(1755, '2026-09-30', 'Natural gas', 10530, 8, NULL);
CALL INSERT_ENERGY_RECORD(1756, '2026-09-30', 'Solar', 6630, 8, NULL);
CALL INSERT_WATER_RECORD(1757, '2026-09-30', 'Municipal water', 143, 8, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1758, '2026-09-30', 'Municipal water', 34, 8, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1759, '2026-09-30', 'Cardboard', 4545, 8, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1760, '2026-09-30', 'Food scraps', 3435, 8, NULL, 'Compost');
CALL INSERT_WASTE_RECORD(1761, '2026-09-30', 'Mixed waste', 3775, 8, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1762, '2026-09-30', 'Surplus food', 2400, 8, NULL, 'Donation');
CALL INSERT_EMISSIONS_RECORD(1763, '2026-09-30', 'Grid electricity emissions', 27972, 8, NULL);
CALL INSERT_EMISSIONS_RECORD(1764, '2026-09-30', 'Natural gas emissions', 1895.4, 8, NULL);
CALL INSERT_ENERGY_RECORD(84, '2025-10-31', 'Grid electricity', 36640, 9, NULL);
CALL INSERT_ENERGY_RECORD(85, '2025-10-31', 'Natural gas', 29950, 9, NULL);
CALL INSERT_WATER_RECORD(86, '2025-10-31', 'Municipal water', 319, 9, NULL, 16, 'Cleaning');
CALL INSERT_WATER_RECORD(87, '2025-10-31', 'Municipal water', 513, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(88, '2025-10-31', 'Food scraps', 5275, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(89, '2025-10-31', 'Glass and cans', 1400, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(90, '2025-10-31', 'Mixed waste', 2740, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(91, '2025-10-31', 'Surplus food', 555, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(92, '2025-10-31', 'Grid electricity emissions', 16488, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(93, '2025-10-31', 'Natural gas emissions', 5391, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(157, '2025-11-25', 'Van delivery emissions', 0.3, 9, NULL);
CALL INSERT_ENERGY_RECORD(237, '2025-11-30', 'Grid electricity', 40780, 9, NULL);
CALL INSERT_ENERGY_RECORD(238, '2025-11-30', 'Natural gas', 32940, 9, NULL);
CALL INSERT_WATER_RECORD(239, '2025-11-30', 'Municipal water', 303, 9, NULL, 15, 'Cleaning');
CALL INSERT_WATER_RECORD(240, '2025-11-30', 'Municipal water', 504, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(241, '2025-11-30', 'Food scraps', 5270, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(242, '2025-11-30', 'Glass and cans', 1315, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(243, '2025-11-30', 'Mixed waste', 2645, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(244, '2025-11-30', 'Surplus food', 610, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(245, '2025-11-30', 'Grid electricity emissions', 18351, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(246, '2025-11-30', 'Natural gas emissions', 5929.2, 9, NULL);
CALL INSERT_ENERGY_RECORD(388, '2025-12-31', 'Grid electricity', 40520, 9, NULL);
CALL INSERT_ENERGY_RECORD(389, '2025-12-31', 'Natural gas', 36830, 9, NULL);
CALL INSERT_WATER_RECORD(390, '2025-12-31', 'Municipal water', 308, 9, NULL, 15, 'Cleaning');
CALL INSERT_WATER_RECORD(391, '2025-12-31', 'Municipal water', 502, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(392, '2025-12-31', 'Food scraps', 5600, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(393, '2025-12-31', 'Glass and cans', 1295, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(394, '2025-12-31', 'Mixed waste', 2730, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(395, '2025-12-31', 'Surplus food', 585, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(396, '2025-12-31', 'Grid electricity emissions', 18234, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(397, '2025-12-31', 'Natural gas emissions', 6629.4, 9, NULL);
CALL INSERT_ENERGY_RECORD(540, '2026-01-31', 'Grid electricity', 42330, 9, NULL);
CALL INSERT_ENERGY_RECORD(541, '2026-01-31', 'Natural gas', 39870, 9, NULL);
CALL INSERT_WATER_RECORD(542, '2026-01-31', 'Municipal water', 293, 9, NULL, 15, 'Cleaning');
CALL INSERT_WATER_RECORD(543, '2026-01-31', 'Municipal water', 516, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(544, '2026-01-31', 'Food scraps', 5340, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(545, '2026-01-31', 'Glass and cans', 1270, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(546, '2026-01-31', 'Mixed waste', 2870, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(547, '2026-01-31', 'Surplus food', 605, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(548, '2026-01-31', 'Grid electricity emissions', 19048.5, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(549, '2026-01-31', 'Natural gas emissions', 7176.6, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(612, '2026-02-18', 'Air freight emissions', 180, 9, NULL);
CALL INSERT_ENERGY_RECORD(695, '2026-02-28', 'Grid electricity', 41670, 9, NULL);
CALL INSERT_ENERGY_RECORD(696, '2026-02-28', 'Natural gas', 35410, 9, NULL);
CALL INSERT_WATER_RECORD(697, '2026-02-28', 'Municipal water', 326, 9, NULL, 16, 'Cleaning');
CALL INSERT_WATER_RECORD(698, '2026-02-28', 'Municipal water', 532, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(699, '2026-02-28', 'Food scraps', 4920, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(700, '2026-02-28', 'Glass and cans', 1325, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(701, '2026-02-28', 'Mixed waste', 2640, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(702, '2026-02-28', 'Surplus food', 575, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(703, '2026-02-28', 'Grid electricity emissions', 18751.5, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(704, '2026-02-28', 'Natural gas emissions', 6373.8, 9, NULL);
CALL INSERT_ENERGY_RECORD(847, '2026-03-31', 'Grid electricity', 38710, 9, NULL);
CALL INSERT_ENERGY_RECORD(848, '2026-03-31', 'Natural gas', 31840, 9, NULL);
CALL INSERT_WATER_RECORD(849, '2026-03-31', 'Municipal water', 323, 9, NULL, 16, 'Cleaning');
CALL INSERT_WATER_RECORD(850, '2026-03-31', 'Municipal water', 549, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(851, '2026-03-31', 'Food scraps', 5550, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(852, '2026-03-31', 'Glass and cans', 1285, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(853, '2026-03-31', 'Mixed waste', 2710, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(854, '2026-03-31', 'Surplus food', 600, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(855, '2026-03-31', 'Grid electricity emissions', 17419.5, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(856, '2026-03-31', 'Natural gas emissions', 5731.2, 9, NULL);
CALL INSERT_ENERGY_RECORD(995, '2026-04-30', 'Grid electricity', 35780, 9, NULL);
CALL INSERT_ENERGY_RECORD(996, '2026-04-30', 'Natural gas', 28760, 9, NULL);
CALL INSERT_WATER_RECORD(997, '2026-04-30', 'Municipal water', 322, 9, NULL, 16, 'Cleaning');
CALL INSERT_WATER_RECORD(998, '2026-04-30', 'Municipal water', 541, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(999, '2026-04-30', 'Food scraps', 4960, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(1000, '2026-04-30', 'Glass and cans', 1300, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(1001, '2026-04-30', 'Mixed waste', 2770, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(1002, '2026-04-30', 'Surplus food', 645, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(1003, '2026-04-30', 'Grid electricity emissions', 16101, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1004, '2026-04-30', 'Natural gas emissions', 5176.8, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1062, '2026-05-02', 'Refrigerant leak', 626.4, 9, NULL);
CALL INSERT_ENERGY_RECORD(1153, '2026-05-31', 'Grid electricity', 38240, 9, NULL);
CALL INSERT_ENERGY_RECORD(1154, '2026-05-31', 'Natural gas', 29450, 9, NULL);
CALL INSERT_WATER_RECORD(1155, '2026-05-31', 'Municipal water', 327, 9, NULL, 16, 'Cleaning');
CALL INSERT_WATER_RECORD(1156, '2026-05-31', 'Municipal water', 528, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1157, '2026-05-31', 'Food scraps', 4885, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(1158, '2026-05-31', 'Glass and cans', 1355, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(1159, '2026-05-31', 'Mixed waste', 2970, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(1160, '2026-05-31', 'Surplus food', 585, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(1161, '2026-05-31', 'Grid electricity emissions', 17208, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1162, '2026-05-31', 'Natural gas emissions', 5301, 9, NULL);
CALL INSERT_ENERGY_RECORD(1304, '2026-06-30', 'Grid electricity', 36650, 9, NULL);
CALL INSERT_ENERGY_RECORD(1305, '2026-06-30', 'Natural gas', 26900, 9, NULL);
CALL INSERT_WATER_RECORD(1306, '2026-06-30', 'Municipal water', 356, 9, NULL, 18, 'Cleaning');
CALL INSERT_WATER_RECORD(1307, '2026-06-30', 'Municipal water', 565, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1308, '2026-06-30', 'Food scraps', 5420, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(1309, '2026-06-30', 'Glass and cans', 1280, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(1310, '2026-06-30', 'Mixed waste', 2745, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(1311, '2026-06-30', 'Surplus food', 635, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(1312, '2026-06-30', 'Grid electricity emissions', 16492.5, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1313, '2026-06-30', 'Natural gas emissions', 4842, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1371, '2026-07-03', 'Van delivery emissions', 6.13, 9, NULL);
CALL INSERT_ENERGY_RECORD(1461, '2026-07-31', 'Grid electricity', 39150, 9, NULL);
CALL INSERT_ENERGY_RECORD(1462, '2026-07-31', 'Natural gas', 26120, 9, NULL);
CALL INSERT_WATER_RECORD(1463, '2026-07-31', 'Municipal water', 353, 9, NULL, 18, 'Cleaning');
CALL INSERT_WATER_RECORD(1464, '2026-07-31', 'Municipal water', 565, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1465, '2026-07-31', 'Food scraps', 5460, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(1466, '2026-07-31', 'Glass and cans', 1265, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(1467, '2026-07-31', 'Mixed waste', 2630, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(1468, '2026-07-31', 'Surplus food', 595, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(1469, '2026-07-31', 'Grid electricity emissions', 17617.5, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1470, '2026-07-31', 'Natural gas emissions', 4701.6, 9, NULL);
CALL INSERT_ENERGY_RECORD(1611, '2026-08-31', 'Grid electricity', 38020, 9, NULL);
CALL INSERT_ENERGY_RECORD(1612, '2026-08-31', 'Natural gas', 27150, 9, NULL);
CALL INSERT_WATER_RECORD(1613, '2026-08-31', 'Municipal water', 333, 9, NULL, 17, 'Cleaning');
CALL INSERT_WATER_RECORD(1614, '2026-08-31', 'Municipal water', 546, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1615, '2026-08-31', 'Food scraps', 4920, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(1616, '2026-08-31', 'Glass and cans', 1360, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(1617, '2026-08-31', 'Mixed waste', 2945, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(1618, '2026-08-31', 'Surplus food', 580, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(1619, '2026-08-31', 'Grid electricity emissions', 17109, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1620, '2026-08-31', 'Natural gas emissions', 4887, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1681, '2026-09-14', 'Van delivery emissions', 0.96, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1684, '2026-09-24', 'Truck freight emissions', 305.55, 9, NULL);
CALL INSERT_ENERGY_RECORD(1765, '2026-09-30', 'Grid electricity', 36720, 9, NULL);
CALL INSERT_ENERGY_RECORD(1766, '2026-09-30', 'Natural gas', 27100, 9, NULL);
CALL INSERT_WATER_RECORD(1767, '2026-09-30', 'Municipal water', 298, 9, NULL, 15, 'Cleaning');
CALL INSERT_WATER_RECORD(1768, '2026-09-30', 'Municipal water', 534, 9, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1769, '2026-09-30', 'Food scraps', 5235, 9, 'Divert 80% of waste from landfill', 'Compost');
CALL INSERT_WASTE_RECORD(1770, '2026-09-30', 'Glass and cans', 1265, 9, 'Divert 80% of waste from landfill', 'Recycling');
CALL INSERT_WASTE_RECORD(1771, '2026-09-30', 'Mixed waste', 2870, 9, 'Divert 80% of waste from landfill', 'Landfill');
CALL INSERT_WASTE_RECORD(1772, '2026-09-30', 'Surplus food', 635, 9, 'Divert 80% of waste from landfill', 'Donation');
CALL INSERT_EMISSIONS_RECORD(1773, '2026-09-30', 'Grid electricity emissions', 16524, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1774, '2026-09-30', 'Natural gas emissions', 4878, 9, NULL);
CALL INSERT_EMISSIONS_RECORD(1, '2025-10-06', 'Truck freight emissions', 630, 10, NULL);
CALL INSERT_ENERGY_RECORD(94, '2025-10-31', 'Diesel', 9780, 10, NULL);
CALL INSERT_ENERGY_RECORD(95, '2025-10-31', 'Grid electricity', 84040, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(96, '2025-10-31', 'Natural gas', 24970, 10, NULL);
CALL INSERT_WATER_RECORD(97, '2025-10-31', 'Municipal water', 38, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(98, '2025-10-31', 'Municipal water', 253, 10, NULL, 139, 'Cooling');
CALL INSERT_WASTE_RECORD(99, '2025-10-31', 'Mixed waste', 1455, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(100, '2025-10-31', 'Scrap steel', 14860, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(101, '2025-10-31', 'Used oil and coolant', 175, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(102, '2025-10-31', 'Diesel emissions', 2640.6, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(103, '2025-10-31', 'Grid electricity emissions', 37818, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(104, '2025-10-31', 'Natural gas emissions', 4494.6, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(151, '2025-11-03', 'Truck freight emissions', 693, 10, NULL);
CALL INSERT_ENERGY_RECORD(247, '2025-11-30', 'Diesel', 9850, 10, NULL);
CALL INSERT_ENERGY_RECORD(248, '2025-11-30', 'Grid electricity', 90630, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(249, '2025-11-30', 'Natural gas', 33320, 10, NULL);
CALL INSERT_WATER_RECORD(250, '2025-11-30', 'Municipal water', 41, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(251, '2025-11-30', 'Municipal water', 262, 10, NULL, 144, 'Cooling');
CALL INSERT_WASTE_RECORD(252, '2025-11-30', 'Mixed waste', 1410, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(253, '2025-11-30', 'Scrap steel', 13365, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(254, '2025-11-30', 'Used oil and coolant', 185, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(255, '2025-11-30', 'Diesel emissions', 2659.5, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(256, '2025-11-30', 'Grid electricity emissions', 40783.5, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(257, '2025-11-30', 'Natural gas emissions', 5997.6, 10, NULL);
CALL INSERT_ENERGY_RECORD(398, '2025-12-31', 'Diesel', 9650, 10, NULL);
CALL INSERT_ENERGY_RECORD(399, '2025-12-31', 'Grid electricity', 100900, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(400, '2025-12-31', 'Natural gas', 40820, 10, NULL);
CALL INSERT_WATER_RECORD(401, '2025-12-31', 'Municipal water', 41, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(402, '2025-12-31', 'Municipal water', 265, 10, NULL, 146, 'Cooling');
CALL INSERT_WASTE_RECORD(403, '2025-12-31', 'Mixed waste', 1385, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(404, '2025-12-31', 'Scrap steel', 15110, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(405, '2025-12-31', 'Used oil and coolant', 180, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(406, '2025-12-31', 'Diesel emissions', 2605.5, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(407, '2025-12-31', 'Grid electricity emissions', 45405, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(408, '2025-12-31', 'Natural gas emissions', 7347.6, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(458, '2026-01-16', 'Rail freight emissions', 910, 10, NULL);
CALL INSERT_ENERGY_RECORD(550, '2026-01-31', 'Diesel', 9330, 10, NULL);
CALL INSERT_ENERGY_RECORD(551, '2026-01-31', 'Grid electricity', 101360, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(552, '2026-01-31', 'Natural gas', 43720, 10, NULL);
CALL INSERT_WATER_RECORD(553, '2026-01-31', 'Municipal water', 39, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(554, '2026-01-31', 'Municipal water', 269, 10, NULL, 148, 'Cooling');
CALL INSERT_WASTE_RECORD(555, '2026-01-31', 'Mixed waste', 1395, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(556, '2026-01-31', 'Scrap steel', 13900, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(557, '2026-01-31', 'Used oil and coolant', 170, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(558, '2026-01-31', 'Diesel emissions', 2519.1, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(559, '2026-01-31', 'Grid electricity emissions', 45612, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(560, '2026-01-31', 'Natural gas emissions', 7869.6, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(608, '2026-02-06', 'Truck freight emissions', 1041.6, 10, NULL);
CALL INSERT_ENERGY_RECORD(705, '2026-02-28', 'Diesel', 9800, 10, NULL);
CALL INSERT_ENERGY_RECORD(706, '2026-02-28', 'Grid electricity', 91340, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(707, '2026-02-28', 'Natural gas', 38790, 10, NULL);
CALL INSERT_WATER_RECORD(708, '2026-02-28', 'Municipal water', 39, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(709, '2026-02-28', 'Municipal water', 270, 10, NULL, 148, 'Cooling');
CALL INSERT_WASTE_RECORD(710, '2026-02-28', 'Mixed waste', 1425, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(711, '2026-02-28', 'Scrap steel', 13595, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(712, '2026-02-28', 'Used oil and coolant', 180, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(713, '2026-02-28', 'Diesel emissions', 2646, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(714, '2026-02-28', 'Grid electricity emissions', 41103, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(715, '2026-02-28', 'Natural gas emissions', 6982.2, 10, NULL);
CALL INSERT_ENERGY_RECORD(857, '2026-03-31', 'Diesel', 9920, 10, NULL);
CALL INSERT_ENERGY_RECORD(858, '2026-03-31', 'Grid electricity', 86390, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(859, '2026-03-31', 'Natural gas', 34040, 10, NULL);
CALL INSERT_WATER_RECORD(860, '2026-03-31', 'Municipal water', 42, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(861, '2026-03-31', 'Municipal water', 270, 10, NULL, 148, 'Cooling');
CALL INSERT_WASTE_RECORD(862, '2026-03-31', 'Mixed waste', 1420, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(863, '2026-03-31', 'Scrap steel', 14045, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(864, '2026-03-31', 'Used oil and coolant', 170, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(865, '2026-03-31', 'Diesel emissions', 2678.4, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(866, '2026-03-31', 'Grid electricity emissions', 38875.5, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(867, '2026-03-31', 'Natural gas emissions', 6127.2, 10, NULL);
CALL INSERT_ENERGY_RECORD(1005, '2026-04-30', 'Diesel', 9920, 10, NULL);
CALL INSERT_ENERGY_RECORD(1006, '2026-04-30', 'Grid electricity', 87880, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(1007, '2026-04-30', 'Natural gas', 25680, 10, NULL);
CALL INSERT_WATER_RECORD(1008, '2026-04-30', 'Municipal water', 41, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1009, '2026-04-30', 'Municipal water', 261, 10, NULL, 144, 'Cooling');
CALL INSERT_WASTE_RECORD(1010, '2026-04-30', 'Mixed waste', 1540, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1011, '2026-04-30', 'Scrap steel', 14910, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1012, '2026-04-30', 'Used oil and coolant', 175, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1013, '2026-04-30', 'Diesel emissions', 2678.4, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1014, '2026-04-30', 'Grid electricity emissions', 39546, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1015, '2026-04-30', 'Natural gas emissions', 4622.4, 10, NULL);
CALL INSERT_ENERGY_RECORD(1163, '2026-05-31', 'Diesel', 9160, 10, NULL);
CALL INSERT_ENERGY_RECORD(1164, '2026-05-31', 'Grid electricity', 88580, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(1165, '2026-05-31', 'Natural gas', 21030, 10, NULL);
CALL INSERT_WATER_RECORD(1166, '2026-05-31', 'Municipal water', 39, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1167, '2026-05-31', 'Municipal water', 252, 10, NULL, 139, 'Cooling');
CALL INSERT_WASTE_RECORD(1168, '2026-05-31', 'Mixed waste', 1505, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1169, '2026-05-31', 'Scrap steel', 14045, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1170, '2026-05-31', 'Used oil and coolant', 175, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1171, '2026-05-31', 'Diesel emissions', 2473.2, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1172, '2026-05-31', 'Grid electricity emissions', 39861, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1173, '2026-05-31', 'Natural gas emissions', 3785.4, 10, NULL);
CALL INSERT_ENERGY_RECORD(1314, '2026-06-30', 'Diesel', 9570, 10, NULL);
CALL INSERT_ENERGY_RECORD(1315, '2026-06-30', 'Grid electricity', 92340, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(1316, '2026-06-30', 'Natural gas', 20210, 10, NULL);
CALL INSERT_WATER_RECORD(1317, '2026-06-30', 'Municipal water', 41, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1318, '2026-06-30', 'Municipal water', 316, 10, NULL, 174, 'Cooling');
CALL INSERT_WASTE_RECORD(1319, '2026-06-30', 'Mixed waste', 1425, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1320, '2026-06-30', 'Scrap steel', 15075, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1321, '2026-06-30', 'Used oil and coolant', 195, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1322, '2026-06-30', 'Diesel emissions', 2583.9, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1323, '2026-06-30', 'Grid electricity emissions', 41553, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1324, '2026-06-30', 'Natural gas emissions', 3637.8, 10, NULL);
CALL INSERT_ENERGY_RECORD(1471, '2026-07-31', 'Diesel', 9220, 10, NULL);
CALL INSERT_ENERGY_RECORD(1472, '2026-07-31', 'Grid electricity', 89220, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(1473, '2026-07-31', 'Natural gas', 18270, 10, NULL);
CALL INSERT_WATER_RECORD(1474, '2026-07-31', 'Municipal water', 41, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1475, '2026-07-31', 'Municipal water', 306, 10, NULL, 168, 'Cooling');
CALL INSERT_WASTE_RECORD(1476, '2026-07-31', 'Mixed waste', 1450, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1477, '2026-07-31', 'Scrap steel', 14700, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1478, '2026-07-31', 'Used oil and coolant', 180, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1479, '2026-07-31', 'Diesel emissions', 2489.4, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1480, '2026-07-31', 'Grid electricity emissions', 40149, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1481, '2026-07-31', 'Natural gas emissions', 3288.6, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1529, '2026-08-10', 'Truck freight emissions', 283.5, 10, NULL);
CALL INSERT_ENERGY_RECORD(1621, '2026-08-31', 'Diesel', 9220, 10, NULL);
CALL INSERT_ENERGY_RECORD(1622, '2026-08-31', 'Grid electricity', 89160, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(1623, '2026-08-31', 'Natural gas', 17960, 10, NULL);
CALL INSERT_WATER_RECORD(1624, '2026-08-31', 'Municipal water', 39, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1625, '2026-08-31', 'Municipal water', 282, 10, NULL, 155, 'Cooling');
CALL INSERT_WASTE_RECORD(1626, '2026-08-31', 'Mixed waste', 1510, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1627, '2026-08-31', 'Scrap steel', 13955, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1628, '2026-08-31', 'Used oil and coolant', 170, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1629, '2026-08-31', 'Diesel emissions', 2489.4, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1630, '2026-08-31', 'Grid electricity emissions', 40122, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1631, '2026-08-31', 'Natural gas emissions', 3232.8, 10, NULL);
CALL INSERT_ENERGY_RECORD(1775, '2026-09-30', 'Diesel', 9760, 10, NULL);
CALL INSERT_ENERGY_RECORD(1776, '2026-09-30', 'Grid electricity', 89340, 10, 'Cut grid electricity use by 15%');
CALL INSERT_ENERGY_RECORD(1777, '2026-09-30', 'Natural gas', 21750, 10, NULL);
CALL INSERT_WATER_RECORD(1778, '2026-09-30', 'Municipal water', 42, 10, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1779, '2026-09-30', 'Municipal water', 261, 10, NULL, 144, 'Cooling');
CALL INSERT_WASTE_RECORD(1780, '2026-09-30', 'Mixed waste', 1485, 10, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1781, '2026-09-30', 'Scrap steel', 12925, 10, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1782, '2026-09-30', 'Used oil and coolant', 195, 10, NULL, 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1783, '2026-09-30', 'Diesel emissions', 2635.2, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1784, '2026-09-30', 'Grid electricity emissions', 40203, 10, NULL);
CALL INSERT_EMISSIONS_RECORD(1785, '2026-09-30', 'Natural gas emissions', 3915, 10, NULL);
CALL INSERT_ENERGY_RECORD(105, '2025-10-31', 'Grid electricity', 14810, 11, NULL);
CALL INSERT_ENERGY_RECORD(106, '2025-10-31', 'Solar', 2940, 11, NULL);
CALL INSERT_WATER_RECORD(107, '2025-10-31', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(108, '2025-10-31', 'Municipal water', 23, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(109, '2025-10-31', 'E-waste', 1230, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(110, '2025-10-31', 'Mixed waste', 280, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(111, '2025-10-31', 'Used batteries', 130, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(112, '2025-10-31', 'Grid electricity emissions', 6664.5, 11, NULL);
CALL INSERT_EMISSIONS_RECORD(155, '2025-11-15', 'Truck freight emissions', 37.8, 11, NULL);
CALL INSERT_ENERGY_RECORD(258, '2025-11-30', 'Grid electricity', 16480, 11, NULL);
CALL INSERT_ENERGY_RECORD(259, '2025-11-30', 'Solar', 1750, 11, NULL);
CALL INSERT_WATER_RECORD(260, '2025-11-30', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(261, '2025-11-30', 'Municipal water', 21, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(262, '2025-11-30', 'E-waste', 1360, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(263, '2025-11-30', 'Mixed waste', 320, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(264, '2025-11-30', 'Used batteries', 140, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(265, '2025-11-30', 'Grid electricity emissions', 7416, 11, NULL);
CALL INSERT_EMISSIONS_RECORD(307, '2025-12-15', 'Van delivery emissions', 0.18, 11, NULL);
CALL INSERT_ENERGY_RECORD(409, '2025-12-31', 'Grid electricity', 16410, 11, NULL);
CALL INSERT_ENERGY_RECORD(410, '2025-12-31', 'Solar', 1260, 11, NULL);
CALL INSERT_WATER_RECORD(411, '2025-12-31', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(412, '2025-12-31', 'Municipal water', 22, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(413, '2025-12-31', 'E-waste', 1210, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(414, '2025-12-31', 'Mixed waste', 280, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(415, '2025-12-31', 'Used batteries', 150, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(416, '2025-12-31', 'Grid electricity emissions', 7384.5, 11, NULL);
CALL INSERT_ENERGY_RECORD(561, '2026-01-31', 'Grid electricity', 17450, 11, NULL);
CALL INSERT_ENERGY_RECORD(562, '2026-01-31', 'Solar', 1530, 11, NULL);
CALL INSERT_WATER_RECORD(563, '2026-01-31', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(564, '2026-01-31', 'Municipal water', 23, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(565, '2026-01-31', 'E-waste', 1360, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(566, '2026-01-31', 'Mixed waste', 280, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(567, '2026-01-31', 'Used batteries', 130, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(568, '2026-01-31', 'Grid electricity emissions', 7852.5, 11, NULL);
CALL INSERT_ENERGY_RECORD(716, '2026-02-28', 'Grid electricity', 16570, 11, NULL);
CALL INSERT_ENERGY_RECORD(717, '2026-02-28', 'Solar', 2230, 11, NULL);
CALL INSERT_WATER_RECORD(718, '2026-02-28', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(719, '2026-02-28', 'Municipal water', 23, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(720, '2026-02-28', 'E-waste', 1315, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(721, '2026-02-28', 'Mixed waste', 295, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(722, '2026-02-28', 'Used batteries', 145, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(723, '2026-02-28', 'Grid electricity emissions', 7456.5, 11, NULL);
CALL INSERT_ENERGY_RECORD(868, '2026-03-31', 'Grid electricity', 16100, 11, NULL);
CALL INSERT_ENERGY_RECORD(869, '2026-03-31', 'Solar', 3230, 11, NULL);
CALL INSERT_WATER_RECORD(870, '2026-03-31', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(871, '2026-03-31', 'Municipal water', 23, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(872, '2026-03-31', 'E-waste', 1245, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(873, '2026-03-31', 'Mixed waste', 280, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(874, '2026-03-31', 'Used batteries', 145, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(875, '2026-03-31', 'Grid electricity emissions', 7245, 11, NULL);
CALL INSERT_ENERGY_RECORD(1016, '2026-04-30', 'Grid electricity', 14780, 11, NULL);
CALL INSERT_ENERGY_RECORD(1017, '2026-04-30', 'Solar', 4460, 11, NULL);
CALL INSERT_WATER_RECORD(1018, '2026-04-30', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1019, '2026-04-30', 'Municipal water', 23, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1020, '2026-04-30', 'E-waste', 1285, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(1021, '2026-04-30', 'Mixed waste', 305, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1022, '2026-04-30', 'Used batteries', 150, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1023, '2026-04-30', 'Grid electricity emissions', 6651, 11, NULL);
CALL INSERT_EMISSIONS_RECORD(1063, '2026-05-12', 'Air freight emissions', 138, 11, NULL);
CALL INSERT_EMISSIONS_RECORD(1068, '2026-05-22', 'Air freight emissions', 486, 11, NULL);
CALL INSERT_ENERGY_RECORD(1174, '2026-05-31', 'Grid electricity', 14350, 11, NULL);
CALL INSERT_ENERGY_RECORD(1175, '2026-05-31', 'Solar', 4820, 11, NULL);
CALL INSERT_WATER_RECORD(1176, '2026-05-31', 'Municipal water', 9, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1177, '2026-05-31', 'Municipal water', 22, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1178, '2026-05-31', 'E-waste', 1345, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(1179, '2026-05-31', 'Mixed waste', 280, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1180, '2026-05-31', 'Used batteries', 130, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1181, '2026-05-31', 'Grid electricity emissions', 6457.5, 11, NULL);
CALL INSERT_EMISSIONS_RECORD(1223, '2026-06-18', 'Truck freight emissions', 277.2, 11, NULL);
CALL INSERT_ENERGY_RECORD(1325, '2026-06-30', 'Grid electricity', 15050, 11, NULL);
CALL INSERT_ENERGY_RECORD(1326, '2026-06-30', 'Solar', 5070, 11, NULL);
CALL INSERT_WATER_RECORD(1327, '2026-06-30', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1328, '2026-06-30', 'Municipal water', 21, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1329, '2026-06-30', 'E-waste', 1380, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(1330, '2026-06-30', 'Mixed waste', 325, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1331, '2026-06-30', 'Used batteries', 135, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1332, '2026-06-30', 'Grid electricity emissions', 6772.5, 11, NULL);
CALL INSERT_ENERGY_RECORD(1482, '2026-07-31', 'Grid electricity', 15760, 11, NULL);
CALL INSERT_ENERGY_RECORD(1483, '2026-07-31', 'Solar', 5160, 11, NULL);
CALL INSERT_WATER_RECORD(1484, '2026-07-31', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1485, '2026-07-31', 'Municipal water', 22, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1486, '2026-07-31', 'E-waste', 1230, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(1487, '2026-07-31', 'Mixed waste', 315, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1488, '2026-07-31', 'Used batteries', 135, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1489, '2026-07-31', 'Grid electricity emissions', 7092, 11, NULL);
CALL INSERT_ENERGY_RECORD(1632, '2026-08-31', 'Grid electricity', 16020, 11, NULL);
CALL INSERT_ENERGY_RECORD(1633, '2026-08-31', 'Solar', 4830, 11, NULL);
CALL INSERT_WATER_RECORD(1634, '2026-08-31', 'Municipal water', 10, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1635, '2026-08-31', 'Municipal water', 23, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1636, '2026-08-31', 'E-waste', 1335, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(1637, '2026-08-31', 'Mixed waste', 290, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1638, '2026-08-31', 'Used batteries', 135, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1639, '2026-08-31', 'Grid electricity emissions', 7209, 11, NULL);
CALL INSERT_ENERGY_RECORD(1786, '2026-09-30', 'Grid electricity', 15430, 11, NULL);
CALL INSERT_ENERGY_RECORD(1787, '2026-09-30', 'Solar', 3860, 11, NULL);
CALL INSERT_WATER_RECORD(1788, '2026-09-30', 'Municipal water', 9, 11, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1789, '2026-09-30', 'Municipal water', 21, 11, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1790, '2026-09-30', 'E-waste', 1330, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_WASTE_RECORD(1791, '2026-09-30', 'Mixed waste', 280, 11, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1792, '2026-09-30', 'Used batteries', 145, 11, 'Send all e-waste to certified recyclers', 'Recycling');
CALL INSERT_EMISSIONS_RECORD(1793, '2026-09-30', 'Grid electricity emissions', 6943.5, 11, NULL);
CALL INSERT_ENERGY_RECORD(113, '2025-10-31', 'Grid electricity', 7210, 12, NULL);
CALL INSERT_ENERGY_RECORD(114, '2025-10-31', 'Natural gas', 5620, 12, NULL);
CALL INSERT_WATER_RECORD(115, '2025-10-31', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(116, '2025-10-31', 'Municipal water', 47, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(117, '2025-10-31', 'Cardboard', 190, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(118, '2025-10-31', 'Mixed waste', 360, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(119, '2025-10-31', 'Returned glass jars', 260, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(120, '2025-10-31', 'Grid electricity emissions', 3244.5, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(121, '2025-10-31', 'Natural gas emissions', 1011.6, 12, NULL);
CALL INSERT_ENERGY_RECORD(266, '2025-11-30', 'Grid electricity', 7940, 12, NULL);
CALL INSERT_ENERGY_RECORD(267, '2025-11-30', 'Natural gas', 7240, 12, NULL);
CALL INSERT_WATER_RECORD(268, '2025-11-30', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(269, '2025-11-30', 'Municipal water', 50, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(270, '2025-11-30', 'Cardboard', 170, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(271, '2025-11-30', 'Mixed waste', 365, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(272, '2025-11-30', 'Returned glass jars', 270, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(273, '2025-11-30', 'Grid electricity emissions', 3573, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(274, '2025-11-30', 'Natural gas emissions', 1303.2, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(306, '2025-12-10', 'Van delivery emissions', 0.23, 12, NULL);
CALL INSERT_ENERGY_RECORD(417, '2025-12-31', 'Grid electricity', 7840, 12, NULL);
CALL INSERT_ENERGY_RECORD(418, '2025-12-31', 'Natural gas', 8590, 12, NULL);
CALL INSERT_WATER_RECORD(419, '2025-12-31', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(420, '2025-12-31', 'Municipal water', 51, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(421, '2025-12-31', 'Cardboard', 180, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(422, '2025-12-31', 'Mixed waste', 325, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(423, '2025-12-31', 'Returned glass jars', 280, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(424, '2025-12-31', 'Grid electricity emissions', 3528, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(425, '2025-12-31', 'Natural gas emissions', 1546.2, 12, NULL);
CALL INSERT_ENERGY_RECORD(569, '2026-01-31', 'Grid electricity', 7670, 12, NULL);
CALL INSERT_ENERGY_RECORD(570, '2026-01-31', 'Natural gas', 9100, 12, NULL);
CALL INSERT_WATER_RECORD(571, '2026-01-31', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(572, '2026-01-31', 'Municipal water', 46, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(573, '2026-01-31', 'Cardboard', 170, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(574, '2026-01-31', 'Mixed waste', 350, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(575, '2026-01-31', 'Returned glass jars', 280, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(576, '2026-01-31', 'Grid electricity emissions', 3451.5, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(577, '2026-01-31', 'Natural gas emissions', 1638, 12, NULL);
CALL INSERT_ENERGY_RECORD(724, '2026-02-28', 'Grid electricity', 7900, 12, NULL);
CALL INSERT_ENERGY_RECORD(725, '2026-02-28', 'Natural gas', 8270, 12, NULL);
CALL INSERT_WATER_RECORD(726, '2026-02-28', 'Municipal water', 21, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(727, '2026-02-28', 'Municipal water', 49, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(728, '2026-02-28', 'Cardboard', 175, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(729, '2026-02-28', 'Mixed waste', 355, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(730, '2026-02-28', 'Returned glass jars', 255, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(731, '2026-02-28', 'Grid electricity emissions', 3555, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(732, '2026-02-28', 'Natural gas emissions', 1488.6, 12, NULL);
CALL INSERT_ENERGY_RECORD(876, '2026-03-31', 'Grid electricity', 6880, 12, NULL);
CALL INSERT_ENERGY_RECORD(877, '2026-03-31', 'Natural gas', 6450, 12, NULL);
CALL INSERT_WATER_RECORD(878, '2026-03-31', 'Municipal water', 19, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(879, '2026-03-31', 'Municipal water', 49, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(880, '2026-03-31', 'Cardboard', 175, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(881, '2026-03-31', 'Mixed waste', 340, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(882, '2026-03-31', 'Returned glass jars', 240, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(883, '2026-03-31', 'Grid electricity emissions', 3096, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(884, '2026-03-31', 'Natural gas emissions', 1161, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(914, '2026-04-23', 'Truck freight emissions', 52.08, 12, NULL);
CALL INSERT_ENERGY_RECORD(1024, '2026-04-30', 'Grid electricity', 7150, 12, NULL);
CALL INSERT_ENERGY_RECORD(1025, '2026-04-30', 'Natural gas', 5370, 12, NULL);
CALL INSERT_WATER_RECORD(1026, '2026-04-30', 'Municipal water', 21, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1027, '2026-04-30', 'Municipal water', 50, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1028, '2026-04-30', 'Cardboard', 170, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1029, '2026-04-30', 'Mixed waste', 325, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1030, '2026-04-30', 'Returned glass jars', 245, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1031, '2026-04-30', 'Grid electricity emissions', 3217.5, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1032, '2026-04-30', 'Natural gas emissions', 966.6, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1072, '2026-05-23', 'Air freight emissions', 243, 12, NULL);
CALL INSERT_ENERGY_RECORD(1182, '2026-05-31', 'Grid electricity', 6910, 12, NULL);
CALL INSERT_ENERGY_RECORD(1183, '2026-05-31', 'Natural gas', 4800, 12, NULL);
CALL INSERT_WATER_RECORD(1184, '2026-05-31', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1185, '2026-05-31', 'Municipal water', 49, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1186, '2026-05-31', 'Cardboard', 185, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1187, '2026-05-31', 'Mixed waste', 355, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1188, '2026-05-31', 'Returned glass jars', 250, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1189, '2026-05-31', 'Grid electricity emissions', 3109.5, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1190, '2026-05-31', 'Natural gas emissions', 864, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1221, '2026-06-13', 'Truck freight emissions', 209.48, 12, NULL);
CALL INSERT_ENERGY_RECORD(1333, '2026-06-30', 'Grid electricity', 7510, 12, NULL);
CALL INSERT_ENERGY_RECORD(1334, '2026-06-30', 'Natural gas', 3860, 12, NULL);
CALL INSERT_WATER_RECORD(1335, '2026-06-30', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1336, '2026-06-30', 'Municipal water', 49, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1337, '2026-06-30', 'Cardboard', 190, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1338, '2026-06-30', 'Mixed waste', 350, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1339, '2026-06-30', 'Returned glass jars', 250, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1340, '2026-06-30', 'Grid electricity emissions', 3379.5, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1341, '2026-06-30', 'Natural gas emissions', 694.8, 12, NULL);
CALL INSERT_ENERGY_RECORD(1490, '2026-07-31', 'Grid electricity', 7150, 12, NULL);
CALL INSERT_ENERGY_RECORD(1491, '2026-07-31', 'Natural gas', 3840, 12, NULL);
CALL INSERT_WATER_RECORD(1492, '2026-07-31', 'Municipal water', 21, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1493, '2026-07-31', 'Municipal water', 47, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1494, '2026-07-31', 'Cardboard', 180, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1495, '2026-07-31', 'Mixed waste', 325, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1496, '2026-07-31', 'Returned glass jars', 275, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1497, '2026-07-31', 'Grid electricity emissions', 3217.5, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1498, '2026-07-31', 'Natural gas emissions', 691.2, 12, NULL);
CALL INSERT_ENERGY_RECORD(1640, '2026-08-31', 'Grid electricity', 7420, 12, NULL);
CALL INSERT_ENERGY_RECORD(1641, '2026-08-31', 'Natural gas', 3790, 12, NULL);
CALL INSERT_WATER_RECORD(1642, '2026-08-31', 'Municipal water', 19, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1643, '2026-08-31', 'Municipal water', 50, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1644, '2026-08-31', 'Cardboard', 170, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1645, '2026-08-31', 'Mixed waste', 355, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1646, '2026-08-31', 'Returned glass jars', 280, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1647, '2026-08-31', 'Grid electricity emissions', 3339, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1648, '2026-08-31', 'Natural gas emissions', 682.2, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1678, '2026-09-09', 'Truck freight emissions', 18.9, 12, NULL);
CALL INSERT_ENERGY_RECORD(1794, '2026-09-30', 'Grid electricity', 6880, 12, NULL);
CALL INSERT_ENERGY_RECORD(1795, '2026-09-30', 'Natural gas', 4730, 12, NULL);
CALL INSERT_WATER_RECORD(1796, '2026-09-30', 'Municipal water', 20, 12, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1797, '2026-09-30', 'Municipal water', 49, 12, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1798, '2026-09-30', 'Cardboard', 175, 12, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1799, '2026-09-30', 'Mixed waste', 340, 12, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1800, '2026-09-30', 'Returned glass jars', 255, 12, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1801, '2026-09-30', 'Grid electricity emissions', 3096, 12, NULL);
CALL INSERT_EMISSIONS_RECORD(1802, '2026-09-30', 'Natural gas emissions', 851.4, 12, NULL);
CALL INSERT_ENERGY_RECORD(122, '2025-10-31', 'Grid electricity', 136390, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(123, '2025-10-31', 'Natural gas', 11150, 13, NULL);
CALL INSERT_ENERGY_RECORD(124, '2025-10-31', 'Wind', 50680, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(125, '2025-10-31', 'Groundwater', 865, 13, NULL, 606, 'Cooling');
CALL INSERT_WATER_RECORD(126, '2025-10-31', 'Municipal water', 29, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(127, '2025-10-31', 'Cardboard', 950, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(128, '2025-10-31', 'Contaminated plastic', 2130, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(129, '2025-10-31', 'Plastic scrap for regrind', 8895, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(130, '2025-10-31', 'Grid electricity emissions', 61375.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(131, '2025-10-31', 'Natural gas emissions', 2007, 13, NULL);
CALL INSERT_ENERGY_RECORD(275, '2025-11-30', 'Grid electricity', 144110, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(276, '2025-11-30', 'Natural gas', 14770, 13, NULL);
CALL INSERT_ENERGY_RECORD(277, '2025-11-30', 'Wind', 53640, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(278, '2025-11-30', 'Groundwater', 845, 13, NULL, 592, 'Cooling');
CALL INSERT_WATER_RECORD(279, '2025-11-30', 'Municipal water', 30, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(280, '2025-11-30', 'Cardboard', 925, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(281, '2025-11-30', 'Contaminated plastic', 2160, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(282, '2025-11-30', 'Plastic scrap for regrind', 8815, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(283, '2025-11-30', 'Grid electricity emissions', 64849.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(284, '2025-11-30', 'Natural gas emissions', 2658.6, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(304, '2025-12-03', 'Truck freight emissions', 1755.6, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(308, '2025-12-18', 'Truck freight emissions', 1159.2, 13, NULL);
CALL INSERT_ENERGY_RECORD(426, '2025-12-31', 'Grid electricity', 151050, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(427, '2025-12-31', 'Natural gas', 18360, 13, NULL);
CALL INSERT_ENERGY_RECORD(428, '2025-12-31', 'Wind', 58870, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(429, '2025-12-31', 'Groundwater', 924, 13, NULL, 647, 'Cooling');
CALL INSERT_WATER_RECORD(430, '2025-12-31', 'Municipal water', 31, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(431, '2025-12-31', 'Cardboard', 845, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(432, '2025-12-31', 'Contaminated plastic', 2220, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(433, '2025-12-31', 'Plastic scrap for regrind', 8385, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(434, '2025-12-31', 'Grid electricity emissions', 67972.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(435, '2025-12-31', 'Natural gas emissions', 3304.8, 13, NULL);
CALL INSERT_ENERGY_RECORD(578, '2026-01-31', 'Grid electricity', 153620, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(579, '2026-01-31', 'Natural gas', 17870, 13, NULL);
CALL INSERT_ENERGY_RECORD(580, '2026-01-31', 'Wind', 56710, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(581, '2026-01-31', 'Groundwater', 848, 13, NULL, 594, 'Cooling');
CALL INSERT_WATER_RECORD(582, '2026-01-31', 'Municipal water', 31, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(583, '2026-01-31', 'Cardboard', 880, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(584, '2026-01-31', 'Contaminated plastic', 1970, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(585, '2026-01-31', 'Plastic scrap for regrind', 8930, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(586, '2026-01-31', 'Grid electricity emissions', 69129, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(587, '2026-01-31', 'Natural gas emissions', 3216.6, 13, NULL);
CALL INSERT_ENERGY_RECORD(733, '2026-02-28', 'Grid electricity', 156210, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(734, '2026-02-28', 'Natural gas', 17210, 13, NULL);
CALL INSERT_ENERGY_RECORD(735, '2026-02-28', 'Wind', 50180, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(736, '2026-02-28', 'Groundwater', 837, 13, NULL, 586, 'Cooling');
CALL INSERT_WATER_RECORD(737, '2026-02-28', 'Municipal water', 29, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(738, '2026-02-28', 'Cardboard', 840, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(739, '2026-02-28', 'Contaminated plastic', 2195, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(740, '2026-02-28', 'Plastic scrap for regrind', 8860, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(741, '2026-02-28', 'Grid electricity emissions', 70294.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(742, '2026-02-28', 'Natural gas emissions', 3097.8, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(762, '2026-03-07', 'Rail freight emissions', 1662.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(765, '2026-03-23', 'Truck freight emissions', 966, 13, NULL);
CALL INSERT_ENERGY_RECORD(885, '2026-03-31', 'Grid electricity', 137850, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(886, '2026-03-31', 'Natural gas', 13650, 13, NULL);
CALL INSERT_ENERGY_RECORD(887, '2026-03-31', 'Wind', 46980, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(888, '2026-03-31', 'Groundwater', 909, 13, NULL, 636, 'Cooling');
CALL INSERT_WATER_RECORD(889, '2026-03-31', 'Municipal water', 31, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(890, '2026-03-31', 'Cardboard', 935, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(891, '2026-03-31', 'Contaminated plastic', 2205, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(892, '2026-03-31', 'Plastic scrap for regrind', 9465, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(893, '2026-03-31', 'Grid electricity emissions', 62032.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(894, '2026-03-31', 'Natural gas emissions', 2457, 13, NULL);
CALL INSERT_ENERGY_RECORD(1033, '2026-04-30', 'Grid electricity', 133230, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(1034, '2026-04-30', 'Natural gas', 11450, 13, NULL);
CALL INSERT_ENERGY_RECORD(1035, '2026-04-30', 'Wind', 43550, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(1036, '2026-04-30', 'Groundwater', 889, 13, NULL, 622, 'Cooling');
CALL INSERT_WATER_RECORD(1037, '2026-04-30', 'Municipal water', 30, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1038, '2026-04-30', 'Cardboard', 925, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1039, '2026-04-30', 'Contaminated plastic', 1940, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1040, '2026-04-30', 'Plastic scrap for regrind', 8860, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1041, '2026-04-30', 'Grid electricity emissions', 59953.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1042, '2026-04-30', 'Natural gas emissions', 2061, 13, NULL);
CALL INSERT_ENERGY_RECORD(1191, '2026-05-31', 'Grid electricity', 133550, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(1192, '2026-05-31', 'Natural gas', 9260, 13, NULL);
CALL INSERT_ENERGY_RECORD(1193, '2026-05-31', 'Wind', 38520, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(1194, '2026-05-31', 'Groundwater', 834, 13, NULL, 584, 'Cooling');
CALL INSERT_WATER_RECORD(1195, '2026-05-31', 'Municipal water', 30, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1196, '2026-05-31', 'Cardboard', 945, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1197, '2026-05-31', 'Contaminated plastic', 2145, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1198, '2026-05-31', 'Plastic scrap for regrind', 9265, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1199, '2026-05-31', 'Grid electricity emissions', 60097.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1200, '2026-05-31', 'Natural gas emissions', 1666.8, 13, NULL);
CALL INSERT_ENERGY_RECORD(1342, '2026-06-30', 'Grid electricity', 142140, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(1343, '2026-06-30', 'Natural gas', 8460, 13, NULL);
CALL INSERT_ENERGY_RECORD(1344, '2026-06-30', 'Wind', 36250, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(1345, '2026-06-30', 'Groundwater', 1053, 13, NULL, 737, 'Cooling');
CALL INSERT_WATER_RECORD(1346, '2026-06-30', 'Municipal water', 29, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1347, '2026-06-30', 'Cardboard', 935, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1348, '2026-06-30', 'Contaminated plastic', 2240, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1349, '2026-06-30', 'Plastic scrap for regrind', 8800, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1350, '2026-06-30', 'Grid electricity emissions', 63963, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1351, '2026-06-30', 'Natural gas emissions', 1522.8, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1378, '2026-07-17', 'Rail freight emissions', 1100, 13, NULL);
CALL INSERT_ENERGY_RECORD(1499, '2026-07-31', 'Grid electricity', 155050, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(1500, '2026-07-31', 'Natural gas', 8000, 13, NULL);
CALL INSERT_ENERGY_RECORD(1501, '2026-07-31', 'Wind', 33920, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(1502, '2026-07-31', 'Groundwater', 1072, 13, NULL, 750, 'Cooling');
CALL INSERT_WATER_RECORD(1503, '2026-07-31', 'Municipal water', 29, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1504, '2026-07-31', 'Cardboard', 860, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1505, '2026-07-31', 'Contaminated plastic', 2230, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1506, '2026-07-31', 'Plastic scrap for regrind', 9365, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1507, '2026-07-31', 'Grid electricity emissions', 69772.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1508, '2026-07-31', 'Natural gas emissions', 1440, 13, NULL);
CALL INSERT_ENERGY_RECORD(1649, '2026-08-31', 'Grid electricity', 155040, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(1650, '2026-08-31', 'Natural gas', 8300, 13, NULL);
CALL INSERT_ENERGY_RECORD(1651, '2026-08-31', 'Wind', 37210, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(1652, '2026-08-31', 'Groundwater', 1107, 13, NULL, 775, 'Cooling');
CALL INSERT_WATER_RECORD(1653, '2026-08-31', 'Municipal water', 31, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1654, '2026-08-31', 'Cardboard', 890, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1655, '2026-08-31', 'Contaminated plastic', 2250, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1656, '2026-08-31', 'Plastic scrap for regrind', 9645, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1657, '2026-08-31', 'Grid electricity emissions', 69768, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1658, '2026-08-31', 'Natural gas emissions', 1494, 13, NULL);
CALL INSERT_ENERGY_RECORD(1803, '2026-09-30', 'Grid electricity', 136390, 13, 'Get 40% of electricity from wind');
CALL INSERT_ENERGY_RECORD(1804, '2026-09-30', 'Natural gas', 9610, 13, NULL);
CALL INSERT_ENERGY_RECORD(1805, '2026-09-30', 'Wind', 42230, 13, 'Get 40% of electricity from wind');
CALL INSERT_WATER_RECORD(1806, '2026-09-30', 'Groundwater', 910, 13, NULL, 637, 'Cooling');
CALL INSERT_WATER_RECORD(1807, '2026-09-30', 'Municipal water', 30, 13, NULL, 0, 'Cleaning');
CALL INSERT_WASTE_RECORD(1808, '2026-09-30', 'Cardboard', 955, 13, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1809, '2026-09-30', 'Contaminated plastic', 2235, 13, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1810, '2026-09-30', 'Plastic scrap for regrind', 9525, 13, NULL, 'Reuse');
CALL INSERT_EMISSIONS_RECORD(1811, '2026-09-30', 'Grid electricity emissions', 61375.5, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(1812, '2026-09-30', 'Natural gas emissions', 1729.8, 13, NULL);
CALL INSERT_EMISSIONS_RECORD(3, '2025-10-13', 'Van delivery emissions', 20.25, 14, NULL);
CALL INSERT_ENERGY_RECORD(132, '2025-10-31', 'Grid electricity', 5890, 14, NULL);
CALL INSERT_ENERGY_RECORD(133, '2025-10-31', 'Natural gas', 19370, 14, NULL);
CALL INSERT_WATER_RECORD(134, '2025-10-31', 'Municipal water', 13, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(135, '2025-10-31', 'Municipal water', 65, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(136, '2025-10-31', 'Broken ceramics', 395, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(137, '2025-10-31', 'Clay scraps', 1085, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(138, '2025-10-31', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(139, '2025-10-31', 'Grid electricity emissions', 2650.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(140, '2025-10-31', 'Natural gas emissions', 3486.6, 14, NULL);
CALL INSERT_ENERGY_RECORD(285, '2025-11-30', 'Grid electricity', 6330, 14, NULL);
CALL INSERT_ENERGY_RECORD(286, '2025-11-30', 'Natural gas', 20580, 14, NULL);
CALL INSERT_WATER_RECORD(287, '2025-11-30', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(288, '2025-11-30', 'Municipal water', 68, 14, NULL, 19, 'Production');
CALL INSERT_WASTE_RECORD(289, '2025-11-30', 'Broken ceramics', 395, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(290, '2025-11-30', 'Clay scraps', 1105, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(291, '2025-11-30', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(292, '2025-11-30', 'Grid electricity emissions', 2848.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(293, '2025-11-30', 'Natural gas emissions', 3704.4, 14, NULL);
CALL INSERT_ENERGY_RECORD(436, '2025-12-31', 'Grid electricity', 6750, 14, NULL);
CALL INSERT_ENERGY_RECORD(437, '2025-12-31', 'Natural gas', 21020, 14, NULL);
CALL INSERT_WATER_RECORD(438, '2025-12-31', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(439, '2025-12-31', 'Municipal water', 63, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(440, '2025-12-31', 'Broken ceramics', 380, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(441, '2025-12-31', 'Clay scraps', 1105, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(442, '2025-12-31', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(443, '2025-12-31', 'Grid electricity emissions', 3037.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(444, '2025-12-31', 'Natural gas emissions', 3783.6, 14, NULL);
CALL INSERT_ENERGY_RECORD(588, '2026-01-31', 'Grid electricity', 6580, 14, NULL);
CALL INSERT_ENERGY_RECORD(589, '2026-01-31', 'Natural gas', 22350, 14, NULL);
CALL INSERT_WATER_RECORD(590, '2026-01-31', 'Municipal water', 13, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(591, '2026-01-31', 'Municipal water', 65, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(592, '2026-01-31', 'Broken ceramics', 350, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(593, '2026-01-31', 'Clay scraps', 1150, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(594, '2026-01-31', 'Glaze waste', 45, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(595, '2026-01-31', 'Grid electricity emissions', 2961, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(596, '2026-01-31', 'Natural gas emissions', 4023, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(615, '2026-02-25', 'Truck freight emissions', 35.44, 14, NULL);
CALL INSERT_ENERGY_RECORD(743, '2026-02-28', 'Grid electricity', 6820, 14, NULL);
CALL INSERT_ENERGY_RECORD(744, '2026-02-28', 'Natural gas', 20450, 14, NULL);
CALL INSERT_WATER_RECORD(745, '2026-02-28', 'Municipal water', 13, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(746, '2026-02-28', 'Municipal water', 61, 14, NULL, 17, 'Production');
CALL INSERT_WASTE_RECORD(747, '2026-02-28', 'Broken ceramics', 380, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(748, '2026-02-28', 'Clay scraps', 1135, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(749, '2026-02-28', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(750, '2026-02-28', 'Grid electricity emissions', 3069, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(751, '2026-02-28', 'Natural gas emissions', 3681, 14, NULL);
CALL INSERT_ENERGY_RECORD(895, '2026-03-31', 'Grid electricity', 5920, 14, NULL);
CALL INSERT_ENERGY_RECORD(896, '2026-03-31', 'Natural gas', 19260, 14, NULL);
CALL INSERT_WATER_RECORD(897, '2026-03-31', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(898, '2026-03-31', 'Municipal water', 65, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(899, '2026-03-31', 'Broken ceramics', 375, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(900, '2026-03-31', 'Clay scraps', 1050, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(901, '2026-03-31', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(902, '2026-03-31', 'Grid electricity emissions', 2664, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(903, '2026-03-31', 'Natural gas emissions', 3466.8, 14, NULL);
CALL INSERT_ENERGY_RECORD(1043, '2026-04-30', 'Grid electricity', 6250, 14, NULL);
CALL INSERT_ENERGY_RECORD(1044, '2026-04-30', 'Natural gas', 19250, 14, NULL);
CALL INSERT_WATER_RECORD(1045, '2026-04-30', 'Municipal water', 13, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1046, '2026-04-30', 'Municipal water', 66, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(1047, '2026-04-30', 'Broken ceramics', 405, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1048, '2026-04-30', 'Clay scraps', 1140, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1049, '2026-04-30', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1050, '2026-04-30', 'Grid electricity emissions', 2812.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1051, '2026-04-30', 'Natural gas emissions', 3465, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1067, '2026-05-21', 'Air freight emissions', 87, 14, NULL);
CALL INSERT_ENERGY_RECORD(1201, '2026-05-31', 'Grid electricity', 5750, 14, NULL);
CALL INSERT_ENERGY_RECORD(1202, '2026-05-31', 'Natural gas', 17960, 14, NULL);
CALL INSERT_WATER_RECORD(1203, '2026-05-31', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1204, '2026-05-31', 'Municipal water', 66, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(1205, '2026-05-31', 'Broken ceramics', 390, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1206, '2026-05-31', 'Clay scraps', 1120, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1207, '2026-05-31', 'Glaze waste', 35, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1208, '2026-05-31', 'Grid electricity emissions', 2587.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1209, '2026-05-31', 'Natural gas emissions', 3232.8, 14, NULL);
CALL INSERT_ENERGY_RECORD(1352, '2026-06-30', 'Grid electricity', 6170, 14, NULL);
CALL INSERT_ENERGY_RECORD(1353, '2026-06-30', 'Natural gas', 17450, 14, NULL);
CALL INSERT_WATER_RECORD(1354, '2026-06-30', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1355, '2026-06-30', 'Municipal water', 67, 14, NULL, 19, 'Production');
CALL INSERT_WASTE_RECORD(1356, '2026-06-30', 'Broken ceramics', 380, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1357, '2026-06-30', 'Clay scraps', 1165, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1358, '2026-06-30', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1359, '2026-06-30', 'Grid electricity emissions', 2776.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1360, '2026-06-30', 'Natural gas emissions', 3141, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1375, '2026-07-05', 'Van delivery emissions', 10, 14, NULL);
CALL INSERT_ENERGY_RECORD(1509, '2026-07-31', 'Grid electricity', 6320, 14, NULL);
CALL INSERT_ENERGY_RECORD(1510, '2026-07-31', 'Natural gas', 17580, 14, NULL);
CALL INSERT_WATER_RECORD(1511, '2026-07-31', 'Municipal water', 15, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1512, '2026-07-31', 'Municipal water', 60, 14, NULL, 17, 'Production');
CALL INSERT_WASTE_RECORD(1513, '2026-07-31', 'Broken ceramics', 410, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1514, '2026-07-31', 'Clay scraps', 1030, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1515, '2026-07-31', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1516, '2026-07-31', 'Grid electricity emissions', 2844, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1517, '2026-07-31', 'Natural gas emissions', 3164.4, 14, NULL);
CALL INSERT_ENERGY_RECORD(1659, '2026-08-31', 'Grid electricity', 6170, 14, NULL);
CALL INSERT_ENERGY_RECORD(1660, '2026-08-31', 'Natural gas', 16830, 14, NULL);
CALL INSERT_WATER_RECORD(1661, '2026-08-31', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1662, '2026-08-31', 'Municipal water', 61, 14, NULL, 17, 'Production');
CALL INSERT_WASTE_RECORD(1663, '2026-08-31', 'Broken ceramics', 355, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1664, '2026-08-31', 'Clay scraps', 1025, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1665, '2026-08-31', 'Glaze waste', 45, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1666, '2026-08-31', 'Grid electricity emissions', 2776.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1667, '2026-08-31', 'Natural gas emissions', 3029.4, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1683, '2026-09-21', 'Truck freight emissions', 52.92, 14, NULL);
CALL INSERT_ENERGY_RECORD(1813, '2026-09-30', 'Grid electricity', 6090, 14, NULL);
CALL INSERT_ENERGY_RECORD(1814, '2026-09-30', 'Natural gas', 17170, 14, NULL);
CALL INSERT_WATER_RECORD(1815, '2026-09-30', 'Municipal water', 14, 14, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1816, '2026-09-30', 'Municipal water', 64, 14, NULL, 18, 'Production');
CALL INSERT_WASTE_RECORD(1817, '2026-09-30', 'Broken ceramics', 350, 14, NULL, 'Landfill');
CALL INSERT_WASTE_RECORD(1818, '2026-09-30', 'Clay scraps', 1135, 14, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1819, '2026-09-30', 'Glaze waste', 40, 14, 'Send no glaze waste to landfill', 'Hazardous disposal');
CALL INSERT_EMISSIONS_RECORD(1820, '2026-09-30', 'Grid electricity emissions', 2740.5, 14, NULL);
CALL INSERT_EMISSIONS_RECORD(1821, '2026-09-30', 'Natural gas emissions', 3090.6, 14, NULL);
CALL INSERT_ENERGY_RECORD(141, '2025-10-31', 'Grid electricity', 9060, 15, NULL);
CALL INSERT_ENERGY_RECORD(142, '2025-10-31', 'Natural gas', 5040, 15, NULL);
CALL INSERT_ENERGY_RECORD(143, '2025-10-31', 'Solar', 1360, 15, NULL);
CALL INSERT_WATER_RECORD(144, '2025-10-31', 'Municipal water', 10, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(145, '2025-10-31', 'Municipal water', 27, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(146, '2025-10-31', 'Cardboard', 275, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(147, '2025-10-31', 'Fabric offcuts', 480, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(148, '2025-10-31', 'Mixed waste', 395, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(149, '2025-10-31', 'Grid electricity emissions', 4077, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(150, '2025-10-31', 'Natural gas emissions', 907.2, 15, NULL);
CALL INSERT_ENERGY_RECORD(294, '2025-11-30', 'Grid electricity', 9200, 15, NULL);
CALL INSERT_ENERGY_RECORD(295, '2025-11-30', 'Natural gas', 6520, 15, NULL);
CALL INSERT_ENERGY_RECORD(296, '2025-11-30', 'Solar', 910, 15, NULL);
CALL INSERT_WATER_RECORD(297, '2025-11-30', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(298, '2025-11-30', 'Municipal water', 27, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(299, '2025-11-30', 'Cardboard', 275, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(300, '2025-11-30', 'Fabric offcuts', 485, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(301, '2025-11-30', 'Mixed waste', 415, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(302, '2025-11-30', 'Grid electricity emissions', 4140, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(303, '2025-11-30', 'Natural gas emissions', 1173.6, 15, NULL);
CALL INSERT_ENERGY_RECORD(445, '2025-12-31', 'Grid electricity', 10420, 15, NULL);
CALL INSERT_ENERGY_RECORD(446, '2025-12-31', 'Natural gas', 8190, 15, NULL);
CALL INSERT_ENERGY_RECORD(447, '2025-12-31', 'Solar', 620, 15, NULL);
CALL INSERT_WATER_RECORD(448, '2025-12-31', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(449, '2025-12-31', 'Municipal water', 27, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(450, '2025-12-31', 'Cardboard', 255, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(451, '2025-12-31', 'Fabric offcuts', 515, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(452, '2025-12-31', 'Mixed waste', 380, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(453, '2025-12-31', 'Grid electricity emissions', 4689, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(454, '2025-12-31', 'Natural gas emissions', 1474.2, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(459, '2026-01-19', 'Truck freight emissions', 198.24, 15, NULL);
CALL INSERT_ENERGY_RECORD(597, '2026-01-31', 'Grid electricity', 9920, 15, NULL);
CALL INSERT_ENERGY_RECORD(598, '2026-01-31', 'Natural gas', 8820, 15, NULL);
CALL INSERT_ENERGY_RECORD(599, '2026-01-31', 'Solar', 810, 15, NULL);
CALL INSERT_WATER_RECORD(600, '2026-01-31', 'Municipal water', 10, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(601, '2026-01-31', 'Municipal water', 25, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(602, '2026-01-31', 'Cardboard', 280, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(603, '2026-01-31', 'Fabric offcuts', 545, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(604, '2026-01-31', 'Mixed waste', 440, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(605, '2026-01-31', 'Grid electricity emissions', 4464, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(606, '2026-01-31', 'Natural gas emissions', 1587.6, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(610, '2026-02-14', 'Air freight emissions', 324, 15, NULL);
CALL INSERT_ENERGY_RECORD(752, '2026-02-28', 'Grid electricity', 9670, 15, NULL);
CALL INSERT_ENERGY_RECORD(753, '2026-02-28', 'Natural gas', 8000, 15, NULL);
CALL INSERT_ENERGY_RECORD(754, '2026-02-28', 'Solar', 1210, 15, NULL);
CALL INSERT_WATER_RECORD(755, '2026-02-28', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(756, '2026-02-28', 'Municipal water', 26, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(757, '2026-02-28', 'Cardboard', 260, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(758, '2026-02-28', 'Fabric offcuts', 495, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(759, '2026-02-28', 'Mixed waste', 410, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(760, '2026-02-28', 'Grid electricity emissions', 4351.5, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(761, '2026-02-28', 'Natural gas emissions', 1440, 15, NULL);
CALL INSERT_ENERGY_RECORD(904, '2026-03-31', 'Grid electricity', 9480, 15, NULL);
CALL INSERT_ENERGY_RECORD(905, '2026-03-31', 'Natural gas', 6790, 15, NULL);
CALL INSERT_ENERGY_RECORD(906, '2026-03-31', 'Solar', 1680, 15, NULL);
CALL INSERT_WATER_RECORD(907, '2026-03-31', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(908, '2026-03-31', 'Municipal water', 26, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(909, '2026-03-31', 'Cardboard', 275, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(910, '2026-03-31', 'Fabric offcuts', 485, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(911, '2026-03-31', 'Mixed waste', 395, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(912, '2026-03-31', 'Grid electricity emissions', 4266, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(913, '2026-03-31', 'Natural gas emissions', 1222.2, 15, NULL);
CALL INSERT_ENERGY_RECORD(1052, '2026-04-30', 'Grid electricity', 8940, 15, NULL);
CALL INSERT_ENERGY_RECORD(1053, '2026-04-30', 'Natural gas', 5150, 15, NULL);
CALL INSERT_ENERGY_RECORD(1054, '2026-04-30', 'Solar', 2190, 15, NULL);
CALL INSERT_WATER_RECORD(1055, '2026-04-30', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1056, '2026-04-30', 'Municipal water', 25, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1057, '2026-04-30', 'Cardboard', 275, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1058, '2026-04-30', 'Fabric offcuts', 500, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1059, '2026-04-30', 'Mixed waste', 420, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1060, '2026-04-30', 'Grid electricity emissions', 4023, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1061, '2026-04-30', 'Natural gas emissions', 927, 15, NULL);
CALL INSERT_ENERGY_RECORD(1210, '2026-05-31', 'Grid electricity', 8530, 15, NULL);
CALL INSERT_ENERGY_RECORD(1211, '2026-05-31', 'Natural gas', 4540, 15, NULL);
CALL INSERT_ENERGY_RECORD(1212, '2026-05-31', 'Solar', 2460, 15, NULL);
CALL INSERT_WATER_RECORD(1213, '2026-05-31', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1214, '2026-05-31', 'Municipal water', 26, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1215, '2026-05-31', 'Cardboard', 260, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1216, '2026-05-31', 'Fabric offcuts', 485, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1217, '2026-05-31', 'Mixed waste', 440, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1218, '2026-05-31', 'Grid electricity emissions', 3838.5, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1219, '2026-05-31', 'Natural gas emissions', 817.2, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1222, '2026-06-15', 'Rail freight emissions', 255, 15, NULL);
CALL INSERT_ENERGY_RECORD(1361, '2026-06-30', 'Grid electricity', 8940, 15, NULL);
CALL INSERT_ENERGY_RECORD(1362, '2026-06-30', 'Natural gas', 3710, 15, NULL);
CALL INSERT_ENERGY_RECORD(1363, '2026-06-30', 'Solar', 2670, 15, NULL);
CALL INSERT_WATER_RECORD(1364, '2026-06-30', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1365, '2026-06-30', 'Municipal water', 26, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1366, '2026-06-30', 'Cardboard', 260, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1367, '2026-06-30', 'Fabric offcuts', 530, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1368, '2026-06-30', 'Mixed waste', 420, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1369, '2026-06-30', 'Grid electricity emissions', 4023, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1370, '2026-06-30', 'Natural gas emissions', 667.8, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1377, '2026-07-12', 'Van delivery emissions', 0.36, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1379, '2026-07-19', 'Truck freight emissions', 2.94, 15, NULL);
CALL INSERT_ENERGY_RECORD(1518, '2026-07-31', 'Grid electricity', 9820, 15, NULL);
CALL INSERT_ENERGY_RECORD(1519, '2026-07-31', 'Natural gas', 3460, 15, NULL);
CALL INSERT_ENERGY_RECORD(1520, '2026-07-31', 'Solar', 2680, 15, NULL);
CALL INSERT_WATER_RECORD(1521, '2026-07-31', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1522, '2026-07-31', 'Municipal water', 25, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1523, '2026-07-31', 'Cardboard', 270, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1524, '2026-07-31', 'Fabric offcuts', 510, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1525, '2026-07-31', 'Mixed waste', 420, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1526, '2026-07-31', 'Grid electricity emissions', 4419, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1527, '2026-07-31', 'Natural gas emissions', 622.8, 15, NULL);
CALL INSERT_ENERGY_RECORD(1668, '2026-08-31', 'Grid electricity', 9790, 15, NULL);
CALL INSERT_ENERGY_RECORD(1669, '2026-08-31', 'Natural gas', 3880, 15, NULL);
CALL INSERT_ENERGY_RECORD(1670, '2026-08-31', 'Solar', 2370, 15, NULL);
CALL INSERT_WATER_RECORD(1671, '2026-08-31', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1672, '2026-08-31', 'Municipal water', 27, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1673, '2026-08-31', 'Cardboard', 265, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1674, '2026-08-31', 'Fabric offcuts', 545, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1675, '2026-08-31', 'Mixed waste', 440, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1676, '2026-08-31', 'Grid electricity emissions', 4405.5, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1677, '2026-08-31', 'Natural gas emissions', 698.4, 15, NULL);
CALL INSERT_ENERGY_RECORD(1822, '2026-09-30', 'Grid electricity', 8940, 15, NULL);
CALL INSERT_ENERGY_RECORD(1823, '2026-09-30', 'Natural gas', 4530, 15, NULL);
CALL INSERT_ENERGY_RECORD(1824, '2026-09-30', 'Solar', 1810, 15, NULL);
CALL INSERT_WATER_RECORD(1825, '2026-09-30', 'Municipal water', 11, 15, NULL, 0, 'Cleaning');
CALL INSERT_WATER_RECORD(1826, '2026-09-30', 'Municipal water', 25, 15, NULL, 0, 'Production');
CALL INSERT_WASTE_RECORD(1827, '2026-09-30', 'Cardboard', 280, 15, NULL, 'Recycling');
CALL INSERT_WASTE_RECORD(1828, '2026-09-30', 'Fabric offcuts', 535, 15, NULL, 'Reuse');
CALL INSERT_WASTE_RECORD(1829, '2026-09-30', 'Mixed waste', 385, 15, NULL, 'Landfill');
CALL INSERT_EMISSIONS_RECORD(1830, '2026-09-30', 'Grid electricity emissions', 4023, 15, NULL);
CALL INSERT_EMISSIONS_RECORD(1831, '2026-09-30', 'Natural gas emissions', 815.4, 15, NULL);