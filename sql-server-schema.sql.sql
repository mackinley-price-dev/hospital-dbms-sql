/*
Group 4
create_scripts.sql
28 November 2026
INFT 2101
*/
--PATIENT
--Delete table if it exists 
DROP TABLE IF EXISTS patient; 
--Create patient table
CREATE TABLE patient( 
    patient_id INT IDENTITY(1,1) PRIMARY KEY, 
    first_name VARCHAR (255) NOT NULL, 
    last_name VARCHAR (255) NOT NULL, 
    address VARCHAR (255),
    city VARCHAR (255),
    province VARCHAR (255),
    postal_code VARCHAR (7),
    phone_number VARCHAR (15), --longest phone number possible is 15 digits
    sex CHAR(1) NOT NULL, 
    hcn VARCHAR (20) -- not setting Not Null because technically someone can be treated without a hcn
);
--PATIENT ARCHIVE 
-- Delete table if it exists
DROP TABLE IF EXISTS patient_archive;
-- Create patient_archive table
CREATE TABLE patient_archive (
    patient_archive_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(255),
    province VARCHAR(255),
    postal_code VARCHAR(255),
    phone_number VARCHAR(15),
    hcn VARCHAR(20),
    sex CHAR(1),
    last_discharged_date DATE,
    archived_date DATE NOT NULL
);
--PHYSICIAN 
--Delete table if it exists 
DROP TABLE IF EXISTS physician; 
--Create physician table
CREATE TABLE physician( 
    physician_id INT IDENTITY(1,1) PRIMARY KEY, 
    first_name VARCHAR (255), 
    last_name VARCHAR (255), 
    phone_number VARCHAR (15),
    specialty VARCHAR (255) NOT NULL
);
--ROOM_TYPE
--Delete table if it exists 
DROP TABLE IF EXISTS room_type;  
--Create room type table
CREATE TABLE room_type( 
    room_type VARCHAR(50) PRIMARY KEY, 
    max_beds int NOT NULL
);
--FINANCIAL_SOURCE
--Delete table if it exists 
DROP TABLE IF EXISTS financial_source; 
--Create financial source table
CREATE TABLE financial_source( 
    financial_source_id INT IDENTITY(1,1) PRIMARY KEY, 
    source_name VARCHAR (255) NOT NULL
);
--COST_CENTRE
--Delete table if it exists 
DROP TABLE IF EXISTS cost_centre;  
--Create cost centre table
CREATE TABLE cost_centre( 
    cost_centre_id INT PRIMARY KEY, 
    name VARCHAR (255) NOT NULL
);
--ROOM 
--Delete table if it exists 
DROP TABLE IF EXISTS room;  
--Create room table
CREATE TABLE room( 
    room_number INT PRIMARY KEY, 
    room_type VARCHAR(50) NOT NULL REFERENCES room_type(room_type)
);
--BED 
--Delete table if it exists 
DROP TABLE IF EXISTS bed;  
--Create bed table
CREATE TABLE bed( 
    location_id INT PRIMARY KEY, 
    room_number INT NOT NULL REFERENCES room(room_number),
    bed_letter CHAR(1) NOT NULL,
    extension INT
);
--ADMISSION
-- Delete table if it exists
DROP TABLE IF EXISTS admission;
-- Create admission table
CREATE TABLE admission (
    admission_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patient(patient_id),
    date_admitted DATE NOT NULL,
    referring_physician_id INT REFERENCES physician(physician_id),
    date_discharged DATE
);
--APPOINTMENT 
--Delete table if it exists 
DROP TABLE IF EXISTS appointment;   
--Create appointment table
CREATE TABLE appointment( 
    appointment_id INT IDENTITY(1,1) PRIMARY KEY, 
    patient_id INT NOT NULL REFERENCES patient(patient_id),
    physician_id INT NOT NULL REFERENCES physician(physician_id),
    time TIME NOT NULL,
    date date NOT NULL,
    status VARCHAR (50) NOT NULL
);
--APPOINTMENT_HISTORY 
-- Delete table if it exists
DROP TABLE IF EXISTS appointment_history;
-- Create appointment_history table
CREATE TABLE appointment_history (
    appointment_history_id INT IDENTITY(1,1) PRIMARY KEY,
    appointment_id INT NOT NULL,
    patient_id INT NOT NULL,
    date DATE,
    time TIME,
    status VARCHAR(50),
    physician_id INT NOT NULL,
    archived_date DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE)
);
--TREATMENT
-- Delete table if it exists
DROP TABLE IF EXISTS treatment;
-- Create treatment table
CREATE TABLE treatment (
    treatment_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patient(patient_id),
    physician_id INT NOT NULL REFERENCES physician(physician_id),
    description VARCHAR(255) NOT NULL,
    date DATE NOT NULL,
    time TIME NOT NULL,
    status VARCHAR(50),
    notes VARCHAR(2000)
);
--COST_ITEM
--Delete table if it exists 
DROP TABLE IF EXISTS cost_item;
--Create cost item table
CREATE TABLE cost_item( 
    item_id INT IDENTITY(1000,1) PRIMARY KEY, 
    cost_centre_id INT REFERENCES cost_centre(cost_centre_id),
    item_description VARCHAR (255) NOT NULL,
    price DECIMAL(10,2) NOT NULL
); 
--COST_ITEM_HISTORY 
-- Delete table if it exists
DROP TABLE IF EXISTS cost_item_history;
-- Create cost_item_history table
CREATE TABLE cost_item_history (
    item_history_id INT IDENTITY(1,1) PRIMARY KEY,
    item_id INT NOT NULL,
    cost_centre_id INT NOT NULL,
    item_description VARCHAR(255),
    effective_date DATE NOT NULL,
    price DECIMAL(10, 2)
);
--PATIENT_FINANCIAL_SOURCE 
-- Delete table if it exists (composite primary key; no identity)
DROP TABLE IF EXISTS patient_financial_source;
-- Create patient_financial_source bridge table
CREATE TABLE patient_financial_source (
    patient_id INT REFERENCES patient(patient_id),
    financial_source_id INT REFERENCES financial_source(financial_source_id),
    policy_number VARCHAR(255),
    PRIMARY KEY (patient_id, financial_source_id)
);
--BED_ALLOCATION 
--Delete table if it exists 
DROP TABLE IF EXISTS bed_allocation;   
--Create bed allocation table
CREATE TABLE bed_allocation( 
    allocation_id INT IDENTITY(1,1) PRIMARY KEY, 
    location_id INT NOT NULL REFERENCES bed(location_id),
    admission_id INT NOT NULL REFERENCES admission(admission_id),
    end_date date,
    start_date date NOT NULL
);
--BED_ALLOCATION_HISTORY 
-- Delete table if it exists
DROP TABLE IF EXISTS allocation_history;
-- Create allocation_history table
CREATE TABLE allocation_history (
    bed_history_id INT IDENTITY(1,1) PRIMARY KEY,
    allocation_id INT NOT NULL,
    location_id INT NOT NULL,
    admission_id INT NOT NULL,
    start_date DATE,
    end_date DATE,
    archived_date DATE NOT NULL,
    change_reason VARCHAR(255)
);
--ADMISSION_PHYSICIAN 
-- Delete table if it exists
DROP TABLE IF EXISTS admission_physician;
-- Create admission_physician bridge table
CREATE TABLE admission_physician (
    admission_id INT REFERENCES admission(admission_id),
    attending_physician_id INT REFERENCES physician(physician_id),
    date DATE NOT NULL,
    PRIMARY KEY (admission_id, attending_physician_id, date)
);
--LAB_RESULTS 
--Delete table if it exists 
DROP TABLE IF EXISTS lab_results;   
--Create lab_results table
CREATE TABLE lab_results( 
    lab_result_id INT IDENTITY(1,1) PRIMARY KEY, 
    admission_id INT NOT NULL REFERENCES admission(admission_id),
    physician_id INT NOT NULL REFERENCES physician(physician_id),
    test_date DATE NOT NULL,
    result_date DATE,
    procedure_name VARCHAR (255) NOT NULL,
    notes VARCHAR (255)
);
--PATIENT_CHARGE 
--Delete table if it exists 
DROP TABLE IF EXISTS patient_charge;
--Create patient charge table
CREATE TABLE patient_charge( 
    transaction_id INT IDENTITY(1,1) PRIMARY KEY, 
    item_id INT NOT NULL REFERENCES cost_item(item_id),
    admission_id INT NOT NULL REFERENCES admission(admission_id),
    date_charged DATE NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    quantity int NOT NULL DEFAULT 1
); 
--CHARGE_COVERAGE 
-- Delete table if it exists (composite primary key; no identity)
DROP TABLE IF EXISTS charge_coverage;
-- Create charge_coverage bridge table
CREATE TABLE charge_coverage (
    transaction_id INT REFERENCES patient_charge(transaction_id),
    financial_source_id INT REFERENCES financial_source(financial_source_id),
    coverage_percentage DECIMAL(5, 2) NOT NULL,
    PRIMARY KEY (transaction_id, financial_source_id)
);