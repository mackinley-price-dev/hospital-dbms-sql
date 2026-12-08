
/*
Group 4
insert_scripts.sql
02 December 2026
INFT 2101
*/

-- 1. ROOM_TYPE (5 Room Types from LRCH Case)
INSERT INTO room_type (room_type, max_beds) VALUES
('PR', 1),  -- Private
('SP', 2),  -- Semiprivate
('IC', 1),  -- Intensive Care
('W3', 3),  -- Ward, 3 beds
('W4', 4);  -- Ward, 4 beds

-- 2. FINANCIAL_SOURCE (4 Payment Sources from Revenue Analysis Report)
INSERT INTO financial_source (source_name) VALUES
('Assure'),
('ESI'),
('Self'),
('Other');

-- 3. COST_CENTRE (5 Cost Centres — exceeds minimum 4-5 requirement)
INSERT INTO cost_centre (cost_centre_id, name) VALUES
(100, 'Room & Board'),
(110, 'Laboratory'),
(125, 'Radiology'),
(130, 'Pharmacy'),
(140, 'Emergency & Procedures');

-- 4. COST_ITEM (11 Items — 2+ per Cost Centre; sequence starts at 1000)
INSERT INTO cost_item (cost_centre_id, item_description, price) VALUES
(100, 'Semi-Private Room', 200.00),     -- 1000 (From case study)
(100, 'Private Room', 250.00),          -- 1001
(100, 'Television Rental', 5.00),       -- 1002 (From case study)
(110, 'Glucose Test', 25.00),           -- 1003 (From case study)
(110, 'Blood Culture', 20.00),          -- 1004 (From case study)
(125, 'Chest X-Ray', 30.00),            -- 1005 (From case study)
(125, 'Ultrasound', 85.00),             -- 1006
(130, 'Pain Medication', 15.00),        -- 1007
(130, 'IV Fluids', 35.00),              -- 1008
(140, 'Stitches', 50.00),               -- 1009
(140, 'Arm Cast', 75.00);               -- 1010

-- 5. COST_ITEM_HISTORY (Historical Price Snapshots)
INSERT INTO cost_item_history (item_id, cost_centre_id, item_description, effective_date, price) VALUES
(1000, 100, 'Semi-Private Room', '2025-01-01', 185.00),
(1001, 100, 'Private Room', '2025-01-01', 235.00),
(1003, 110, 'Glucose Test', '2025-06-01', 22.00),
(1005, 125, 'Chest X-Ray', '2025-06-01', 28.00);

-- 6. ROOM (15 Rooms across all 5 Room Types — includes empty rooms for utilization queries)
INSERT INTO room (room_number, room_type) VALUES
(100, 'SP'),
(101, 'SP'),
(102, 'PR'),
(103, 'SP'),
(104, 'PR'),
(201, 'IC'),
(202, 'IC'),
(203, 'IC'),
(210, 'PR'),
(214, 'W3'),
(281, 'W3'),
(301, 'W4'),
(302, 'W4'),
(328, 'W4'),
(330, 'PR');

-- 7. BED (34 Beds across the 15 Rooms; location_id is INT per create_scripts.sql)
INSERT INTO bed (location_id, room_number, bed_letter, extension) VALUES
(1001, 100, 'A', 4100), (1002, 100, 'B', 4101),
(1011, 101, 'A', 4102), (1012, 101, 'B', 4103),
(1021, 102, 'A', 4104),
(1031, 103, 'A', 4105), (1032, 103, 'B', 4106),
(1041, 104, 'A', 4107), -- Empty PR room
(2011, 201, 'A', 4201),
(2021, 202, 'A', 4202),
(2031, 203, 'A', 4203), -- Empty IC room
(2101, 210, 'A', 4210),
(2141, 214, 'A', 4214), (2142, 214, 'B', 4215), (2143, 214, 'C', 4216),
(2811, 281, 'A', 4281), (2812, 281, 'B', 4282), (2813, 281, 'C', 4283),
(3011, 301, 'A', 4301), (3012, 301, 'B', 4302), (3013, 301, 'C', 4303), (3014, 301, 'D', 4304),
(3021, 302, 'A', 4305), (3022, 302, 'B', 4306), (3023, 302, 'C', 4307), (3024, 302, 'D', 4308), -- Empty W4 room
(3281, 328, 'A', 4622), (3282, 328, 'B', 4623), (3283, 328, 'C', 4624), (3284, 328, 'D', 4625),
(3301, 330, 'A', 4330);

-- 8. PHYSICIAN (6 Physicians — exceeds minimum 5 requirement)
INSERT INTO physician (first_name, last_name, phone_number, specialty) VALUES
('Margaret', 'Thayer', '905-555-4444', 'Pediatrics'),         -- 1
('Arthur', 'Dunn', '905-555-4042', 'Medicine'),         -- 2
('Evelyn', 'Browne', '905-555-1001', 'General Surgery'),         -- 3
('David', 'Chen', '905-555-2210', 'Cardiology'),                 -- 4
('Priya', 'Patel', '905-555-3390', 'Emergency Medicine'),        -- 5
('Marcus', 'Vance', '905-555-7712', 'Orthopedics');             -- 6

-- 9. PATIENT (30 Active Patients across Pickering, Ajax, Whitby, Oshawa, Courtice & Peterborough)
INSERT INTO patient (first_name, last_name, address, city, province, postal_code, phone_number, sex, hcn) VALUES
('Mary', 'Baker', '300 Oak St.', 'Oshawa', 'ON', 'L1Y 1V1', '905-555-5555', 'F', '444 333 222'),                -- 1
('Gregory', 'Kuhn', '142 Maplewood Cres.', 'Whitby', 'ON', 'L1N 4R9', '905-555-1011', 'M', '112 233 445'),      -- 2
('Joann', 'Darnell', '88 Cedarbrook Lane', 'Ajax', 'ON', 'L1S 1B6', '905-555-1012', 'F', '223 344 556'),        -- 3
('Jean-Claude', 'Killy', '419 Pinecrest Ave.', 'Pickering', 'ON', 'L1V 2L5', '905-555-1013', 'M', '334 455 667'), -- 4
('Pedro', 'Gonzalez', '27 Meadowlark Dr.', 'Courtice', 'ON', 'L1E 3T7', '905-555-1014', 'M', '445 566 778'),    -- 5
('Marie', 'Thomas', '504 Silverleaf Rd.', 'Peterborough', 'ON', 'K9H 5P9', '705-555-1015', 'F', '556 677 889'), -- 6
('Luis', 'Cuadra', '77 Birchwood Ct.', 'Oshawa', 'ON', 'L1G 1Z1', '905-555-1016', 'M', '667 788 990'),          -- 7
('Sarah', 'Jenkins', '310 Harborview Way', 'Ajax', 'ON', 'L1T 3G6', '905-555-1017', 'F', '778 899 001'),        -- 8
('Michael', 'Osei', '52 Whispering Pines Rd.', 'Pickering', 'ON', 'L1W 6L2', '905-555-1018', 'M', '889 900 112'), -- 9
('Claire', 'Bouchard', '19 Stonebridge Blvd.', 'Whitby', 'ON', 'L1P 7M4', '905-555-1019', 'F', '990 011 223'),  -- 10
('Liam', 'Tremblay', '412 Autumn Ridge Trail', 'Courtice', 'ON', 'L1E 6C8', '905-555-1020', 'M', '101 202 303'), -- 11
('Amara', 'Nwosu', '65 Riverbend Pkwy.', 'Peterborough', 'ON', 'K9J 6P4', '705-555-1021', 'F', '202 303 404'),   -- 12
('Robert', 'MacLeod', '904 Copperfield Dr.', 'Oshawa', 'ON', 'L1J 5P5', '905-555-1022', 'M', '303 404 505'),    -- 13
('Hannah', 'Kowalski', '28 Sunnyside Terr.', 'Ajax', 'ON', 'L1Z 4K8', '905-555-1023', 'F', '404 505 606'),      -- 14
('Tariq', 'Al-Mansoor', '155 Willowbrook St.', 'Pickering', 'ON', 'L1V 1Y4', '905-555-1024', 'M', '505 606 707'), -- 15
('Elena', 'Rostova', '334 Brookside Ave.', 'Whitby', 'ON', 'L1R 3M6', '905-555-1025', 'F', '606 707 808'),       -- 16
('Noah', 'Sinclair', '711 Orchard Hill Rd.', 'Courtice', 'ON', 'L1E 7E2', '905-555-1026', 'M', '707 808 909'),   -- 17
('Fatima', 'Diallo', '82 Lakeview Cres.', 'Peterborough', 'ON', 'K9K 7X4', '705-555-1027', 'F', '808 909 010'),  -- 18
('Lucas', 'Moreau', '190 Forest Glen Dr.', 'Oshawa', 'ON', 'L1G 3S3', '905-555-1028', 'M', '909 010 121'),      -- 19
('Chloe', 'Bennett', '440 Windermere Way', 'Ajax', 'ON', 'L1S 0B8', '905-555-1029', 'F', '121 232 343'),        -- 20
('Daniel', 'Cho', '18 Clearbrook Path', 'Pickering', 'ON', 'L1W 2K5', '905-555-1030', 'M', '232 343 454'),      -- 21
('Grace', 'Okafor', '505 Meadowview Rd.', 'Whitby', 'ON', 'L1N 0G3', '905-555-1031', 'F', '343 454 565'),       -- 22
('Ethan', 'Gallagher', '93 Cloverdale St.', 'Courtice', 'ON', 'L1E 3R7', '905-555-1032', 'M', '454 565 676'),   -- 23
('Maya', 'Sharma', '275 Pinehollow Ave.', 'Peterborough', 'ON', 'K9H 6Z9', '705-555-1033', 'F', '565 676 787'), -- 24
('Owen', 'Fraser', '610 Timberline Ct.', 'Oshawa', 'ON', 'L1K 1W5', '905-555-1034', 'M', '676 787 898'),        -- 25
('Zoe', 'Lindqvist', '124 Bayshore Dr.', 'Ajax', 'ON', 'L1T 5B7', '905-555-1035', 'F', '787 898 909'),          -- 26
('Caleb', 'Mensah', '802 Valleyview Rd.', 'Pickering', 'ON', 'L1V 3W6', '905-555-1036', 'M', '898 909 012'),    -- 27
('Nadia', 'Haddad', '390 Hawthorne Blvd.', 'Whitby', 'ON', 'L1P 6C2', '905-555-1037', 'F', '912 823 734'),      -- 28
('Liam', 'Vandenberg', '512 Ridgewood Cres.', 'Courtice', 'ON', 'L1E 6A3', '905-555-1038', 'M', '823 734 645'), -- 29
('Sofia', 'Castillo', '74 Bridgeview Terr.', 'Peterborough', 'ON', 'K9J 4X6', '705-555-1039', 'F', '734 645 556'); -- 30


-- 10. PATIENT_ARCHIVE 
INSERT INTO patient_archive (patient_id, first_name, last_name, address, city, province, postal_code, phone_number, hcn, sex, last_discharged_date, archived_date) VALUES
(901, 'Arthur', 'Pendelton', '12 Millbrook St.', 'Oshawa', 'ON', 'L1H 1A1', '905-555-8801', 111222333, 'M', '2022-05-14', '2025-05-15'),
(902, 'Beatrice', 'Gagnon', '44 Creekside Ave.', 'Whitby', 'ON', 'L1N 1R8', '905-555-8802', 222333444, 'F', '2022-09-20', '2025-09-21');

-- 11. PATIENT_FINANCIAL_SOURCE 
INSERT INTO patient_financial_source (patient_id, financial_source_id, policy_number) VALUES
(1, 2, 'ESI-884120'), (1, 1, 'ASR-102938'),
(2, 1, 'ASR-204910'), 
(3, 1, 'ASR-309481'), 
(4, 2, 'ESI-992014'), 
(5, 1, 'ASR-410293'),
(6, 2, 'ESI-774123'), 
(7, 3, NULL),         
(8, 1, 'ASR-512039'), 
(9, 4, 'OTH-661209'),
(10, 1, 'ASR-619283'),
(11, 2, 'ESI-551029'),
(12, 3, NULL),        
(13, 1, 'ASR-719204'),
(14, 2, 'ESI-441092'),
(15, 1, 'ASR-819203'),
(16, 3, NULL),        
(17, 4, 'OTH-771234'),
(18, 1, 'ASR-910293'),
(19, 2, 'ESI-331094'),
(20, 1, 'ASR-119283'),
(21, 3, NULL),
(22, 2, 'ESI-221094'),
(23, 1, 'ASR-229384'),
(24, 4, 'OTH-881234'),
(25, 1, 'ASR-339485'),
(26, 2, 'ESI-112094'),
(27, 3, NULL),        
(28, 1, 'ASR-449586'),
(29, 2, 'ESI-662094'),
(30, 1, 'ASR-559687');

-- 12. ADMISSION 
INSERT INTO admission (patient_id, date_admitted, referring_physician_id, date_discharged) VALUES
(1,  '2026-11-29', 1, NULL),          -- 1: Active
(2,  '2026-11-28', 2, NULL),          -- 2: Active
(3,  '2026-11-27', 3, NULL),          -- 3: Active
(4,  '2026-11-29', 4, NULL),          -- 4: Active
(5,  '2026-11-26', 2, NULL),          -- 5: Active
(6,  '2026-11-30', 2, NULL),          -- 6: Active
(7,  '2026-11-28', 2, NULL),          -- 7: Active
(8,  '2026-11-29', 1, NULL),          -- 8: Active
(9,  '2026-11-30', 3, NULL),          -- 9: Active
(10, '2026-11-29', 4, NULL),          -- 10: Active
(11, '2026-11-27', 5, NULL),          -- 11: Active
(12, '2026-11-28', 6, NULL),          -- 12: Active
(13, '2026-11-29', 1, NULL),          -- 13: Active
(14, '2026-11-30', 3, NULL),          -- 14: Active
(15, '2026-11-28', 5, NULL),          -- 15: Active
(16, '2026-11-29', 6, NULL),          -- 16: Active
(17, '2026-11-29', 4, '2026-12-03'),  -- 17: Discharging today (2026-12-03)
(18, '2026-11-28', 5, '2026-12-03'),  -- 18: Discharging today (2026-12-03)
(19, '2026-11-27', 6, '2026-12-03'),  -- 19: Discharging today (2026-12-03)
(20, '2026-11-20', 1, '2026-11-23'),  -- 20: Completed stay
(21, '2026-11-18', 2, '2026-11-21'),  -- 21: Completed stay
(22, '2026-11-15', 3, '2026-11-18'),  -- 22: Completed stay
(23, '2026-11-10', 4, '2026-11-13'),  -- 23: Completed stay
(24, '2026-11-05', 5, '2026-11-08'),  -- 24: Completed stay
(25, '2026-11-01', 6, '2026-11-04'),  -- 25: Completed stay
(26, '2026-10-25', 1, '2026-10-28'),  -- 26: Completed stay
(27, '2026-10-20', 2, '2026-10-23'),  -- 27: Completed stay
(28, '2026-10-15', 3, '2026-10-18'),  -- 28: Completed stay
(29, '2026-10-10', 4, '2026-10-13'),  -- 29: Completed stay
(30, '2026-10-05', 5, '2026-10-08'),  -- 30: Completed stay
(1,  '2026-08-10', 1, '2026-08-13'),  -- 31: Prior stay for Patient 1 (readmission)
(4,  '2026-09-02', 4, '2026-09-05');  -- 32: Prior stay for Patient 4 (readmission)

-- 13. ADMISSION_PHYSICIAN (Physicians per stay)
INSERT INTO admission_physician (admission_id, attending_physician_id, date) VALUES
(1, 1, '2026-11-29'), (1, 3, '2026-11-30'),
(2, 2, '2026-11-28'), 
(3, 3, '2026-11-27'),
(4, 4, '2026-11-29'), (4, 5, '2026-11-30'),
(5, 2, '2026-11-26'), 
(6, 2, '2026-11-30'),
(7, 2, '2026-11-28'), 
(8, 1, '2026-11-29'),
(9, 3, '2026-11-30'), 
(10, 4, '2026-11-29');

-- 14. BED_ALLOCATION
INSERT INTO bed_allocation (location_id, admission_id, start_date, end_date) VALUES
(3282, 1,  '2026-11-29', NULL),         -- Active
(1001, 2,  '2026-11-28', NULL),         -- Active
(1012, 3,  '2026-11-27', NULL),         -- Active
(2011, 4,  '2026-11-29', '2026-11-30'), (2101, 4,  '2026-11-30', NULL),         
(1031, 5,  '2026-11-26', NULL),         -- Active
(2143, 6,  '2026-11-30', NULL),         -- Active
(2812, 7,  '2026-11-28', NULL),         -- Active
(1011, 8,  '2026-11-29', NULL),         -- Active
(1021, 9,  '2026-11-30', NULL),         -- Active
(2021, 10, '2026-11-29', NULL),         -- Active
(2141, 11, '2026-11-27', NULL),         -- Active
(2811, 12, '2026-11-28', NULL),         -- Active
(3011, 13, '2026-11-29', NULL),         -- Active
(3012, 14, '2026-11-30', NULL),         -- Active
(3281, 15, '2026-11-28', NULL),         -- Active
(3301, 16, '2026-11-29', NULL),         -- Active
(1032, 17, '2026-11-29', CURRENT_DATE), -- Discharged today
(2142, 18, '2026-11-28', CURRENT_DATE), -- Discharged today
(3013, 19, '2026-11-27', CURRENT_DATE), -- Discharged today
(3282, 31, '2026-08-10', '2026-08-13'); -- Historical stay

-- 15. ALLOCATION_HISTORY (Unalterable Contact-Tracing Audit Log)
INSERT INTO allocation_history (allocation_id, location_id, admission_id, start_date, end_date, archived_date, change_reason) VALUES
(4,  2011, 4,  '2026-11-29', '2026-11-30', '2026-11-30', 'Patient stabilized; transferred from IC 201A to PR 210A'),
(21, 3282, 31, '2026-08-10', '2026-08-13', '2026-08-13', 'Completed stay discharge');

-- 16. APPOINTMENT 
INSERT INTO appointment (patient_id, physician_id, date, time, status) VALUES
(1, 1, '2026-11-25', '09:00:00', 'Completed'),
(1, 1, '2026-12-05', '10:30:00', 'Scheduled'),
(2, 2, '2026-11-26', '11:00:00', 'Completed'),
(3, 3, '2026-12-04', '14:00:00', 'Scheduled'),
(4, 4, '2026-11-28', '08:30:00', 'Completed'),
(4, 4, '2026-12-07', '09:15:00', 'Scheduled'),
(5, 2, '2026-11-24', '13:00:00', 'Completed'),
(6, 2, '2026-12-06', '15:30:00', 'Scheduled'),
(7, 2, '2026-11-27', '10:00:00', 'Completed'),
(8, 1, '2026-12-08', '11:45:00', 'Scheduled'),
(9, 3, '2026-11-29', '09:30:00', 'Completed'),
(10, 4, '2026-12-09', '16:00:00', 'Scheduled'),
(11, 5, '2026-11-25', '10:15:00', 'Completed'),
(12, 6, '2026-12-10', '13:30:00', 'Scheduled'),
(13, 1, '2026-11-28', '14:45:00', 'Completed'),
(14, 3, '2026-12-11', '09:00:00', 'Scheduled'),
(15, 5, '2026-11-26', '15:00:00', 'Completed'),
(16, 6, '2026-12-12', '10:30:00', 'Scheduled'),
(17, 4, '2026-11-28', '11:30:00', 'Completed'),
(18, 5, '2026-11-27', '14:15:00', 'Completed'),
(19, 6, '2026-11-26', '16:15:00', 'Completed'),
(20, 1, '2026-11-20', '09:00:00', 'Completed'),
(21, 2, '2026-11-18', '10:00:00', 'Completed'),
(22, 3, '2026-11-15', '11:00:00', 'Completed'),
(23, 4, '2026-11-10', '13:00:00', 'Completed'),
(24, 5, '2026-11-05', '14:00:00', 'Completed'),
(25, 6, '2026-11-01', '15:00:00', 'Completed'),
(26, 1, '2026-10-25', '09:30:00', 'Completed'),
(27, 2, '2026-10-20', '10:30:00', 'Completed'),
(28, 3, '2026-10-15', '11:30:00', 'Completed');

-- 17. APPOINTMENT_HISTORY
INSERT INTO appointment_history (appointment_id, patient_id, date, time, status, physician_id) VALUES
(1, 1, '2026-11-24', '09:00:00', 'Rescheduled', 1),
(3, 2, '2026-11-25', '11:00:00', 'Cancelled', 2);

-- 18. TREATMENT (Previous & Upcoming Treatments in Simple Terms)
INSERT INTO treatment (patient_id, physician_id, description, date, time, status, notes) VALUES
(1, 1, 'Antibiotic Pills', '2026-11-29', '08:00:00', 'Completed', 'Patient took dose with no side effects'),
(1, 1, 'Breathing Checkup', '2026-12-02', '10:00:00', 'Scheduled', 'Check breathing before going home'),
(2, 2, 'IV Fluids', '2026-11-28', '12:00:00', 'Completed', 'Finished full fluid bag'),
(2, 2, 'Heart Treadmill Test', '2026-12-03', '09:30:00', 'Scheduled', 'No food for 8 hours before test'),
(3, 3, 'Bandage Change', '2026-11-28', '14:00:00', 'Completed', 'Cut looks clean and healing well'),
(3, 3, 'Walking Practice', '2026-12-02', '11:00:00', 'Scheduled', 'Help patient walk down hallway'),
(4, 4, 'Heart Rate Monitoring', '2026-11-30', '07:30:00', 'Completed', 'Heart rate steady and normal'),
(4, 4, 'Heart Ultrasound', '2026-12-03', '13:30:00', 'Scheduled', 'Check how well heart is pumping'),
(5, 2, 'Blood Sugar Check', '2026-11-27', '18:00:00', 'Completed', 'Blood sugar level is normal'),
(6, 2, 'Breathing Treatment', '2026-12-02', '08:30:00', 'Scheduled', 'Give every 6 hours if needed'),
(7, 2, 'Blood Thinner Shot', '2026-11-29', '20:00:00', 'Completed', 'Given as scheduled'),
(8, 1, 'Fever Check & Cooling', '2026-12-02', '09:00:00', 'Scheduled', 'Check temperature every 4 hours');

-- 19. LAB_RESULTS (Simple, Non-Medical Test Names & Notes)
INSERT INTO lab_results (admission_id, physician_id, test_date, result_date, procedure_name, notes) VALUES
(1, 1, '2026-11-29', '2026-11-29', 'Blood Sugar Test', 'Result came back normal'),
(1, 1, '2026-11-30', '2026-11-30', 'Throat Swab', 'No infection found'),
(4, 4, '2026-11-29', '2026-11-29', 'Chest X-Ray', 'Lungs look clear and healthy'),
(4, 4, '2026-11-30', '2026-12-01', 'Heart Rate Check', 'Heartbeat is steady and normal'),
(2, 2, '2026-11-28', '2026-11-28', 'Routine Blood Test', 'Everything looks normal, follow up next week'),
(5, 2, '2026-11-27', '2026-11-27', 'General Blood Work', 'Levels are in the normal range');

-- 20. PATIENT_CHARGE 
INSERT INTO patient_charge (item_id, admission_id, date_charged, unit_price, quantity) VALUES
(1000, 1, '2026-11-29', 200.00, 1), -- 1: Semi-Private Room
(1002, 1, '2026-11-29',   5.00, 1), -- 2: Television Rental
(1003, 1, '2026-11-29',  25.00, 1), -- 3: Glucose Test
(1000, 1, '2026-11-30', 200.00, 1), -- 4: Semi-Private Room
(1004, 1, '2026-11-30',  20.00, 1), -- 5: Blood Culture
(1001, 4, '2026-11-29', 250.00, 1), -- 6: Private Room
(1005, 4, '2026-11-29',  30.00, 1), -- 7: Chest X-Ray
(1009, 4, '2026-11-30',  50.00, 1), -- 8: Stitches
(1000, 2, '2026-11-28', 200.00, 1), -- 9: Semi-Private Room
(1008, 2, '2026-11-28',  35.00, 2), -- 10: IV Fluids
(1001, 9, '2026-12-01', 250.00, 1), -- 11: Private Room
(1006, 9, '2026-12-01',  85.00, 1), -- 12: Ultrasound
(1003, 5, '2026-12-01',  25.00, 1), -- 13: Glucose Test
(1007, 6, '2026-12-01',  15.00, 1); -- 14: Pain Medication

-- 21. CHARGE_COVERAGE 
INSERT INTO charge_coverage (transaction_id, financial_source_id, coverage_percentage) VALUES
(1,  1, 80.00), (1,  2, 20.00),
(2,  3, 100.00),
(3,  1, 100.00),
(4,  1, 80.00), (4,  2, 20.00),
(5,  1, 100.00),
(6,  2, 100.00),
(7,  2, 100.00),
(8,  2, 100.00),
(9,  1, 100.00),
(10, 1, 100.00),
(11, 4, 100.00),
(12, 4, 100.00),
(13, 1, 100.00),
(14, 2, 100.00);
