#create DATABASE DaimondFactory;
use DaimondFactory;

#table creation supplier 
CREATE TABLE Supplier (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactPerson VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255),
    Country VARCHAR(50),
    SupplierStatus VARCHAR(20) DEFAULT 'Active'
);
SHOW TABLES;
#table creation diamond purchase 
CREATE TABLE DiamondPurchase (
    PurchaseID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierID INT NOT NULL,
    PurchaseDate DATE NOT NULL,
    InvoiceNumber VARCHAR(50),

    DiamondType VARCHAR(30) NOT NULL,
    DiamondShape VARCHAR(30) NOT NULL,

    RequiredQuantity INT NOT NULL,
    RequiredTotalCaratWeight DECIMAL(10,2) NOT NULL,

    TotalPurchaseCost DECIMAL(12,2) NOT NULL,

    PaymentStatus VARCHAR(20) DEFAULT 'Pending',
    PurchaseStatus VARCHAR(20) DEFAULT 'Ordered',

    CONSTRAINT fk_purchase_supplier
        FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
);

# inserting data table supplier 
INSERT INTO Supplier
(
    SupplierName,
    ContactPerson,
    Phone,
    Email,
    Address,
    Country,
    SupplierStatus
)
VALUES
(
    'Raj Diamonds Ltd.',
    'Amit Shah',
    '+91-9876543210',
    'amit@rajdiamonds.com',
    'Surat, Gujarat',
    'India',
    'Active'
),
(
    'Bharat Gems Pvt. Ltd.',
    'Rohan Mehta',
    '+91-9825012345',
    'rohan@bharatgems.com',
    'Mumbai, Maharashtra',
    'India',
    'Active'
),
(
    'Global Diamond Traders',
    'Neha Patel',
    '+91-9898011223',
    'neha@globaldiamonds.com',
    'Ahmedabad, Gujarat',
    'India',
    'Active'
),
(
    'Shree Jewels Suppliers',
    'Karan Desai',
    '+91-9765432109',
    'karan@shreejewels.com',
    'Jaipur, Rajasthan',
    'India',
    'Active'
),
(
    'Surat Diamond House',
    'Priya Joshi',
    '+91-9812345678',
    'priya@suratdiamondhouse.com',
    'Surat, Gujarat',
    'India',
    'Active'
),
(
    'Maharashtra Gems',
    'Vikram Kulkarni',
    '+91-9988776655',
    'vikram@mahagems.com',
    'Pune, Maharashtra',
    'India',
    'Active'
),
(
    'PureCarat International',
    'Ananya Rao',
    '+91-9876123450',
    'ananya@purecarat.com',
    'Bengaluru, Karnataka',
    'India',
    'Active'
),
(
    'Royal Stones Pvt. Ltd.',
    'Manish Agarwal',
    '+91-9900112233',
    'manish@royalstones.com',
    'New Delhi, Delhi',
    'India',
    'Active'
),
(
    'Navratna Diamond Suppliers',
    'Pooja Shah',
    '+91-9834567890',
    'pooja@navratnadiamonds.com',
    'Vadodara, Gujarat',
    'India',
    'Active'
),
(
    'Elegant Gems Corporation',
    'Arjun Malhotra',
    '+91-9798765432',
    'arjun@elegantgems.com',
    'Kolkata, West Bengal',
    'India',
    'Active'
);

select * from Supplier;
#inserting data in diamond purchase 
INSERT INTO DiamondPurchase
(
    SupplierID,
    PurchaseDate,
    InvoiceNumber,
    DiamondType,
    DiamondShape,
    RequiredQuantity,
    RequiredTotalCaratWeight,
    TotalPurchaseCost,
    PaymentStatus,
    PurchaseStatus
)
VALUES
(
    1,
    '2026-01-10',
    'INV-1001',
    'Natural',
    'Round',
    100,
    50.00,
    250000.00,
    'Paid',
    'Received'
),
(
    2,
    '2026-01-15',
    'INV-1002',
    'Lab-Grown',
    'Oval',
    60,
    30.00,
    90000.00,
    'Paid',
    'Received'
),
(
    3,
    '2026-02-02',
    'INV-1003',
    'Natural',
    'Princess',
    80,
    40.00,
    180000.00,
    'Partially Paid',
    'Received'
),
(
    4,
    '2026-02-18',
    'INV-1004',
    'Natural',
    'Pear',
    45,
    22.50,
    135000.00,
    'Pending',
    'Ordered'
),
(
    5,
    '2026-03-05',
    'INV-1005',
    'Lab-Grown',
    'Round',
    150,
    75.00,
    180000.00,
    'Paid',
    'Received'
),
(
    6,
    '2026-03-20',
    'INV-1006',
    'Natural',
    'Emerald',
    35,
    17.50,
    157500.00,
    'Paid',
    'Received'
),
(
    7,
    '2026-04-01',
    'INV-1007',
    'Natural',
    'Cushion',
    50,
    25.00,
    125000.00,
    'Partially Paid',
    'Received'
),
(
    8,
    '2026-04-16',
    'INV-1008',
    'Lab-Grown',
    'Princess',
    120,
    60.00,
    144000.00,
    'Paid',
    'Received'
),
(
    9,
    '2026-05-03',
    'INV-1009',
    'Natural',
    'Marquise',
    30,
    15.00,
    105000.00,
    'Pending',
    'Ordered'
),
(
    10,
    '2026-05-22',
    'INV-1010',
    'Natural',
    'Radiant',
    40,
    20.00,
    120000.00,
    'Paid',
    'Received'
);

#table creation diamondlot 
CREATE TABLE DiamondLot (
    LotID INT AUTO_INCREMENT PRIMARY KEY,

    PurchaseID INT NOT NULL,
    SupplierID INT NOT NULL,

    
    DiamondType VARCHAR(30) NOT NULL,
    DiamondShape VARCHAR(30) NOT NULL,

    ReceivedDate DATE NOT NULL,
    TotalDiamondsReceived INT NOT NULL,
    TotalCaratWeightReceived DECIMAL(10,2) NOT NULL,

    LotLocation VARCHAR(100),
    LotStatus VARCHAR(20) DEFAULT 'Available',
   

    CONSTRAINT fk_lot_purchase
        FOREIGN KEY (PurchaseID)
        REFERENCES DiamondPurchase(PurchaseID),

    CONSTRAINT fk_lot_supplier
        FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
);

#inserting data diamond lot 
INSERT INTO DiamondLot
(
    PurchaseID,
    SupplierID,
    DiamondType,
    DiamondShape,
    ReceivedDate,
    TotalDiamondsReceived,
    TotalCaratWeightReceived,
    LotLocation,
    LotStatus
)
VALUES
(1, 1, 'Natural', 'Round', '2026-01-12', 100, 50.00, 'Warehouse A', 'Available'),
(2, 2, 'Lab-Grown', 'Oval', '2026-01-17', 60, 30.00, 'Warehouse A', 'Available'),
(3, 3, 'Natural', 'Princess', '2026-02-05', 80, 40.00, 'Warehouse B', 'Available'),
(4, 4, 'Natural', 'Pear', '2026-02-21', 45, 22.50, 'Warehouse B', 'Available'),
(5, 5, 'Lab-Grown', 'Round', '2026-03-08', 150, 75.00, 'Warehouse A', 'Available'),
(6, 6, 'Natural', 'Emerald', '2026-03-23', 35, 17.50, 'Warehouse C', 'Available'),
(7, 7, 'Natural', 'Cushion', '2026-04-04', 50, 25.00, 'Warehouse C', 'Available'),
(8, 8, 'Lab-Grown', 'Princess', '2026-04-19', 120, 60.00, 'Warehouse A', 'Available'),
(9, 9, 'Natural', 'Marquise', '2026-05-06', 30, 15.00, 'Warehouse B', 'Available'),
(10, 10, 'Natural', 'Radiant', '2026-05-25', 40, 20.00, 'Warehouse C', 'Available');

select * from DiamondLot;
#table creation purchased diamond 
CREATE TABLE PurchasedDiamond (
    DiamondID INT AUTO_INCREMENT PRIMARY KEY,

    LotID INT NOT NULL,
    PurchaseID INT NOT NULL,
    SupplierID INT NOT NULL,

    DiamondType VARCHAR(30) NOT NULL,
    Shape VARCHAR(30) NOT NULL,
    ColorGrade VARCHAR(10),
    ClarityGrade VARCHAR(10),
    CutGrade VARCHAR(20),

    CaratWeight DECIMAL(10,2) NOT NULL,
    PurchaseCost DECIMAL(12,2) NOT NULL,

    DiamondStatus VARCHAR(20) DEFAULT 'Available',

    FinishedJewelleryID INT NULL,
    DateReceived DATE NOT NULL,

    CONSTRAINT fk_diamond_lot
        FOREIGN KEY (LotID)
        REFERENCES DiamondLot(LotID),

    CONSTRAINT fk_diamond_purchase
        FOREIGN KEY (PurchaseID)
        REFERENCES DiamondPurchase(PurchaseID),

    CONSTRAINT fk_diamond_supplier
        FOREIGN KEY (SupplierID)
        REFERENCES Supplier(SupplierID)
);
#inseting data purchaseddiamond 
INSERT INTO PurchasedDiamond
(
    LotID,
    PurchaseID,
    SupplierID,
    DiamondType,
    Shape,
    ColorGrade,
    ClarityGrade,
    CutGrade,
    CaratWeight,
    PurchaseCost,
    DiamondStatus,
    DateReceived
)
VALUES
(1, 1, 1, 'Natural', 'Round', 'G', 'VS1', 'Excellent', 0.50, 2500.00, 'Available', '2026-01-12'),
(2, 2, 2, 'Lab-Grown', 'Oval', 'F', 'VS2', 'Excellent', 0.50, 1500.00, 'Available', '2026-01-17'),
(3, 3, 3, 'Natural', 'Princess', 'H', 'SI1', 'Very Good', 0.50, 2250.00, 'Available', '2026-02-05'),
(4, 4, 4, 'Natural', 'Pear', 'G', 'VS2', 'Excellent', 0.50, 3000.00, 'Available', '2026-02-21'),
(5, 5, 5, 'Lab-Grown', 'Round', 'E', 'VVS1', 'Excellent', 0.50, 1200.00, 'Available', '2026-03-08'),
(6, 6, 6, 'Natural', 'Emerald', 'F', 'VS1', 'Very Good', 0.50, 4500.00, 'Available', '2026-03-23'),
(7, 7, 7, 'Natural', 'Cushion', 'H', 'SI1', 'Good', 0.50, 2500.00, 'Available', '2026-04-04'),
(8, 8, 8, 'Lab-Grown', 'Princess', 'E', 'VS1', 'Excellent', 0.50, 1200.00, 'Available', '2026-04-19'),
(9, 9, 9, 'Natural', 'Marquise', 'G', 'VS2', 'Very Good', 0.50, 3500.00, 'Available', '2026-05-06'),
(10, 10, 10, 'Natural', 'Radiant', 'F', 'VVS2', 'Excellent', 0.50, 3000.00, 'Available', '2026-05-25');

#table creation department 
CREATE TABLE Department (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,

    DepartmentName VARCHAR(100) NOT NULL,
    DepartmentLocation VARCHAR(100),
    DepartmentSupervisor VARCHAR(100),
    DepartmentStatus VARCHAR(20) DEFAULT 'Active'
);

#table creation employee 
CREATE TABLE Employee (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,

    DepartmentID INT NOT NULL,

    EmployeeNumber VARCHAR(20) UNIQUE NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    JobTitle VARCHAR(100) NOT NULL,
    SkillLevel VARCHAR(30),
    Phone VARCHAR(20),
    HireDate DATE NOT NULL,
    EmploymentStatus VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT fk_employee_department
        FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
);
#insertinf data employee 
INSERT INTO Employee
(
    DepartmentID,
    EmployeeNumber,
    FirstName,
    LastName,
    JobTitle,
    SkillLevel,
    Phone,
    HireDate,
    EmploymentStatus
)
VALUES
(
    1,
    'EMP001',
    'Arjun',
    'Mehta',
    'Jewellery Assembly Worker',
    'Senior',
    '+91-9876500001',
    '2018-04-15',
    'Active'
),
(
    2,
    'EMP002',
    'Riya',
    'Shah',
    'Diamond Setter',
    'Expert',
    '+91-9876500002',
    '2019-07-20',
    'Active'
),
(
    3,
    'EMP003',
    'Amit',
    'Patel',
    'Finishing Specialist',
    'Intermediate',
    '+91-9876500003',
    '2020-01-10',
    'Active'
),
(
    4,
    'EMP004',
    'Neha',
    'Desai',
    'Jewellery Polisher',
    'Senior',
    '+91-9876500004',
    '2017-11-05',
    'Active'
),
(
    5,
    'EMP005',
    'Vikram',
    'Joshi',
    'Quality Control Inspector',
    'Expert',
    '+91-9876500005',
    '2016-08-18',
    'Active'
),
(
    6,
    'EMP006',
    'Ananya',
    'Rao',
    'Packaging Supervisor',
    'Senior',
    '+91-9876500006',
    '2021-03-25',
    'Active'
),
(
    7,
    'EMP007',
    'Karan',
    'Shah',
    'Jewellery Designer',
    'Expert',
    '+91-9876500007',
    '2015-06-12',
    'Active'
),
(
    8,
    'EMP008',
    'Pooja',
    'Mehta',
    'Inventory Coordinator',
    'Intermediate',
    '+91-9876500008',
    '2022-02-14',
    'Active'
),
(
    9,
    'EMP009',
    'Rohan',
    'Patel',
    'Purchasing Officer',
    'Senior',
    '+91-9876500009',
    '2019-09-30',
    'Active'
),
(
    10,
    'EMP010',
    'Sanjay',
    'Kumar',
    'Production Planner',
    'Expert',
    '+91-9876500010',
    '2014-12-01',
    'Active'
);
#inserting data department ran this before inserting employee data as this is the parent table 
INSERT INTO Department
(
    DepartmentName,
    DepartmentLocation,
    DepartmentSupervisor,
    DepartmentStatus
)
VALUES
(
    'Jewellery Assembly',
    'Production Floor A',
    'Rahul Mehta',
    'Active'
),
(
    'Diamond Setting',
    'Production Floor B',
    'Priya Shah',
    'Active'
),
(
    'Finishing',
    'Production Floor C',
    'Amit Patel',
    'Active'
),
(
    'Polishing',
    'Production Floor C',
    'Neha Desai',
    'Active'
),
(
    'Quality Control',
    'Inspection Area',
    'Vikram Joshi',
    'Active'
),
(
    'Packaging',
    'Dispatch Area',
    'Ananya Rao',
    'Active'
),
(
    'Jewellery Design',
    'Design Studio',
    'Karan Shah',
    'Active'
),
(
    'Inventory Management',
    'Warehouse A',
    'Pooja Mehta',
    'Active'
),
(
    'Purchasing',
    'Administration Block',
    'Rohan Patel',
    'Active'
),
(
    'Production Planning',
    'Administration Block',
    'Sanjay Kumar',
    'Active'
);
#table creation jewellerydesign 
CREATE TABLE JewelleryDesign (
    DesignID INT AUTO_INCREMENT PRIMARY KEY,

    DesignCode VARCHAR(20) UNIQUE NOT NULL,
    DesignName VARCHAR(100) NOT NULL,
    JewelleryType VARCHAR(50) NOT NULL,
    MetalType VARCHAR(50) NOT NULL,
    MetalPurity VARCHAR(20) NOT NULL,
    StandardSize VARCHAR(20),
    DesignDescription VARCHAR(255),
    StandardPrice DECIMAL(12,2) NOT NULL,
    DesignStatus VARCHAR(20) DEFAULT 'Active'
);

#inseerting data jewellerydesign 
START TRANSACTION;

INSERT INTO JewelleryDesign
(
    DesignCode,
    DesignName,
    JewelleryType,
    MetalType,
    MetalPurity,
    StandardSize,
    DesignDescription,
    StandardPrice,
    DesignStatus
)
VALUES
(
    'DES001',
    'Classic Round Solitaire',
    'Ring',
    'Gold',
    '18K',
    '16',
    'Classic ring with one round centre diamond',
    85000.00,
    'Active'
),
(
    'DES002',
    'Oval Halo Ring',
    'Ring',
    'Platinum',
    '950',
    '17',
    'Oval centre diamond surrounded by smaller diamonds',
    145000.00,
    'Active'
),
(
    'DES003',
    'Princess Diamond Studs',
    'Earrings',
    'White Gold',
    '18K',
    'Standard',
    'Pair of earrings with princess-cut diamonds',
    95000.00,
    'Active'
),
(
    'DES004',
    'Emerald Pendant',
    'Pendant',
    'Gold',
    '22K',
    'Standard',
    'Pendant containing one emerald-cut diamond',
    110000.00,
    'Active'
),
(
    'DES005',
    'Pear Drop Necklace',
    'Necklace',
    'White Gold',
    '18K',
    'Standard',
    'Necklace with a pear-shaped centre diamond',
    210000.00,
    'Active'
),
(
    'DES006',
    'Cushion Tennis Bracelet',
    'Bracelet',
    'Platinum',
    '950',
    'Medium',
    'Bracelet containing multiple cushion-shaped diamonds',
    275000.00,
    'Active'
),
(
    'DES007',
    'Marquise Wedding Ring',
    'Ring',
    'Rose Gold',
    '18K',
    '18',
    'Wedding ring with a marquise-shaped centre diamond',
    125000.00,
    'Active'
),
(
    'DES008',
    'Radiant Diamond Bangle',
    'Bangle',
    'Gold',
    '22K',
    'Medium',
    'Bangle decorated with radiant-cut diamonds',
    185000.00,
    'Active'
),
(
    'DES009',
    'Round Diamond Pendant',
    'Pendant',
    'Platinum',
    '950',
    'Standard',
    'Simple pendant with a round centre diamond',
    78000.00,
    'Active'
),
(
    'DES010',
    'Princess Bridal Set',
    'Jewellery Set',
    'Gold',
    '18K',
    'Standard',
    'Matching ring, earrings, and necklace set',
    350000.00,
    'Active'
);

COMMIT;
#table creation designdiamondrequirement 
CREATE TABLE DesignDiamondRequirement (
    RequirementID INT AUTO_INCREMENT PRIMARY KEY,

    DesignID INT NOT NULL,

    DiamondType VARCHAR(30) NOT NULL,
    DiamondShape VARCHAR(30) NOT NULL,

    MinimumCaratWeight DECIMAL(10,2),
    MaximumCaratWeight DECIMAL(10,2),

    RequiredQuantity INT NOT NULL,
    DiamondPosition VARCHAR(50) NOT NULL,
    IsMandatory BOOLEAN DEFAULT TRUE,

    CONSTRAINT fk_requirement_design
        FOREIGN KEY (DesignID)
        REFERENCES JewelleryDesign(DesignID)
);

#data insert designdiamondrequirement 
START TRANSACTION;

INSERT INTO DesignDiamondRequirement
(
    DesignID,
    DiamondType,
    DiamondShape,
    MinimumCaratWeight,
    MaximumCaratWeight,
    RequiredQuantity,
    DiamondPosition,
    IsMandatory
)
VALUES
(
    1,
    'Natural',
    'Round',
    0.80,
    1.20,
    1,
    'Centre',
    TRUE
),
(
    2,
    'Natural',
    'Oval',
    1.00,
    1.50,
    1,
    'Centre',
    TRUE
),
(
    3,
    'Natural',
    'Princess',
    0.20,
    0.40,
    2,
    'Earrings',
    TRUE
),
(
    4,
    'Natural',
    'Emerald',
    0.70,
    1.20,
    1,
    'Centre',
    TRUE
),
(
    5,
    'Natural',
    'Pear',
    1.00,
    1.80,
    1,
    'Centre',
    TRUE
),
(
    6,
    'Natural',
    'Cushion',
    0.10,
    0.30,
    20,
    'Bracelet',
    TRUE
),
(
    7,
    'Natural',
    'Marquise',
    0.80,
    1.30,
    1,
    'Centre',
    TRUE
),
(
    8,
    'Natural',
    'Radiant',
    0.10,
    0.25,
    10,
    'Bangle',
    TRUE
),
(
    9,
    'Natural',
    'Round',
    0.50,
    0.90,
    1,
    'Centre',
    TRUE
),
(
    10,
    'Natural',
    'Princess',
    0.10,
    0.30,
    20,
    'Bridal Set',
    TRUE
);

COMMIT;

#taable creation productionorder 
CREATE TABLE ProductionOrder (
    ProductionOrderID INT AUTO_INCREMENT PRIMARY KEY,

    ProductionOrderNumber VARCHAR(30) UNIQUE NOT NULL,

    DesignID INT NOT NULL,
    SupervisorEmployeeID INT NOT NULL,

    OrderDate DATE NOT NULL,
    QuantityRequired INT NOT NULL,
    ProductSize VARCHAR(20),
    MetalType VARCHAR(50),
    Priority VARCHAR(20) DEFAULT 'Normal',

    CurrentStage VARCHAR(50) DEFAULT 'Jewellery Assembly',
    StageStatus VARCHAR(20) DEFAULT 'Pending',

    StartDate DATE,
    ExpectedCompletionDate DATE,
    ActualCompletionDate DATE,

    ProductionStatus VARCHAR(20) DEFAULT 'Planned',
    Remarks VARCHAR(255),

    CONSTRAINT fk_order_design
        FOREIGN KEY (DesignID)
        REFERENCES JewelleryDesign(DesignID),

    CONSTRAINT fk_order_employee
        FOREIGN KEY (SupervisorEmployeeID)
        REFERENCES Employee(EmployeeID)
);
#data insertion productionorder 
START TRANSACTION;

INSERT INTO ProductionOrder
(
    ProductionOrderNumber,
    DesignID,
    SupervisorEmployeeID,
    OrderDate,
    QuantityRequired,
    ProductSize,
    MetalType,
    Priority,
    CurrentStage,
    StageStatus,
    StartDate,
    ExpectedCompletionDate,
    ProductionStatus,
    Remarks
)
SELECT
    v.ProductionOrderNumber,
    d.DesignID,
    e.EmployeeID,
    v.OrderDate,
    v.QuantityRequired,
    v.ProductSize,
    v.MetalType,
    v.Priority,
    v.CurrentStage,
    v.StageStatus,
    v.StartDate,
    v.ExpectedCompletionDate,
    v.ProductionStatus,
    v.Remarks
FROM
(
    SELECT
        'PO-2026-001' AS ProductionOrderNumber,
        'DES001' AS DesignCode,
        'EMP010' AS EmployeeNumber,
        '2026-06-01' AS OrderDate,
        20 AS QuantityRequired,
        '16' AS ProductSize,
        'Gold' AS MetalType,
        'High' AS Priority,
        'Jewellery Assembly' AS CurrentStage,
        'In Progress' AS StageStatus,
        '2026-06-02' AS StartDate,
        '2026-06-15' AS ExpectedCompletionDate,
        'In Progress' AS ProductionStatus,
        'Production of classic solitaire rings' AS Remarks

    UNION ALL

    SELECT
        'PO-2026-002', 'DES002', 'EMP010',
        '2026-06-03', 15, '17', 'Platinum',
        'Normal', 'Diamond Setting', 'Pending',
        '2026-06-04', '2026-06-20', 'Planned',
        'Production of oval halo rings'

    UNION ALL

    SELECT
        'PO-2026-003', 'DES003', 'EMP009',
        '2026-06-05', 25, 'Standard', 'White Gold',
        'Normal', 'Jewellery Assembly', 'Pending',
        '2026-06-06', '2026-06-18', 'Planned',
        'Production of princess diamond earrings'

    UNION ALL

    SELECT
        'PO-2026-004', 'DES004', 'EMP008',
        '2026-06-07', 12, 'Standard', 'Gold',
        'High', 'Finishing', 'In Progress',
        '2026-06-08', '2026-06-22', 'In Progress',
        'Production of emerald pendants'

    UNION ALL

    SELECT
        'PO-2026-005', 'DES005', 'EMP007',
        '2026-06-10', 10, 'Standard', 'White Gold',
        'Normal', 'Jewellery Assembly', 'Pending',
        '2026-06-11', '2026-06-30', 'Planned',
        'Production of pear drop necklaces'

    UNION ALL

    SELECT
        'PO-2026-006', 'DES006', 'EMP006',
        '2026-06-12', 8, 'Medium', 'Platinum',
        'Low', 'Diamond Setting', 'Pending',
        '2026-06-13', '2026-07-05', 'Planned',
        'Production of cushion tennis bracelets'

    UNION ALL

    SELECT
        'PO-2026-007', 'DES007', 'EMP005',
        '2026-06-15', 18, '18', 'Rose Gold',
        'High', 'Polishing', 'In Progress',
        '2026-06-16', '2026-06-29', 'In Progress',
        'Production of marquise wedding rings'

    UNION ALL

    SELECT
        'PO-2026-008', 'DES008', 'EMP004',
        '2026-06-18', 10, 'Medium', 'Gold',
        'Normal', 'Jewellery Assembly', 'Pending',
        '2026-06-19', '2026-07-03', 'Planned',
        'Production of radiant diamond bangles'

    UNION ALL

    SELECT
        'PO-2026-009', 'DES009', 'EMP003',
        '2026-06-20', 30, 'Standard', 'Platinum',
        'Normal', 'Quality Inspection', 'Pending',
        '2026-06-21', '2026-07-01', 'Planned',
        'Production of round diamond pendants'

    UNION ALL

    SELECT
        'PO-2026-010', 'DES010', 'EMP010',
        '2026-06-22', 5, 'Standard', 'Gold',
        'High', 'Diamond Setting', 'Pending',
        '2026-06-23', '2026-07-15', 'Planned',
        'Production of bridal jewellery sets'
) AS v
JOIN JewelleryDesign d
    ON d.DesignCode = v.DesignCode
JOIN Employee e
    ON e.EmployeeNumber = v.EmployeeNumber;

COMMIT;
#tablecreation finished jewellery 
CREATE TABLE FinishedJewellery (
    FinishedJewelleryID INT AUTO_INCREMENT PRIMARY KEY,

    JewellerySerialNumber VARCHAR(30) UNIQUE NOT NULL,

    ProductionOrderID INT NOT NULL,

    ProductType VARCHAR(50) NOT NULL,
    ProductSize VARCHAR(20),
    MetalType VARCHAR(50),
    MetalPurity VARCHAR(20),

    MetalWeight DECIMAL(10,2),
    TotalDiamondCount INT NOT NULL,
    TotalDiamondCaratWeight DECIMAL(10,2),

    ManufacturingCost DECIMAL(12,2) NOT NULL,
    WholesalePrice DECIMAL(12,2) NOT NULL,

    QualityStatus VARCHAR(30) DEFAULT 'Pending Inspection',
    InventoryStatus VARCHAR(20) DEFAULT 'Available',

    CompletionDate DATE,
    Remarks VARCHAR(255),

    CONSTRAINT fk_jewellery_production_order
        FOREIGN KEY (ProductionOrderID)
        REFERENCES ProductionOrder(ProductionOrderID)
);


#linking purchased diamond and adding finished jewellery in it 
ALTER TABLE PurchasedDiamond
ADD CONSTRAINT fk_diamond_finished_jewellery
FOREIGN KEY (FinishedJewelleryID)
REFERENCES FinishedJewellery(FinishedJewelleryID);

SELECT * FROM FinishedJewellery;

ROLLBACK;
#data insertion in finished jewellery 
START TRANSACTION;

INSERT INTO FinishedJewellery
(
    JewellerySerialNumber,
    ProductionOrderID,
    ProductType,
    ProductSize,
    MetalType,
    MetalPurity,
    MetalWeight,
    TotalDiamondCount,
    TotalDiamondCaratWeight,
    ManufacturingCost,
    WholesalePrice,
    QualityStatus,
    InventoryStatus,
    CompletionDate
)
SELECT
    v.JewellerySerialNumber,
    p.ProductionOrderID,
    v.ProductType,
    v.ProductSize,
    v.MetalType,
    v.MetalPurity,
    v.MetalWeight,
    v.TotalDiamondCount,
    v.TotalDiamondCaratWeight,
    v.ManufacturingCost,
    v.WholesalePrice,
    v.QualityStatus,
    v.InventoryStatus,
    v.CompletionDate
FROM
(
    SELECT
        'JW-2026-001' AS JewellerySerialNumber,
        'PO-2026-001' AS ProductionOrderNumber,
        'Ring' AS ProductType,
        '16' AS ProductSize,
        'Gold' AS MetalType,
        '18K' AS MetalPurity,
        4.50 AS MetalWeight,
        1 AS TotalDiamondCount,
        1.00 AS TotalDiamondCaratWeight,
        45000.00 AS ManufacturingCost,
        85000.00 AS WholesalePrice,
        'Passed' AS QualityStatus,
        'Available' AS InventoryStatus,
        '2026-06-15' AS CompletionDate

    UNION ALL

    SELECT
        'JW-2026-002', 'PO-2026-002', 'Ring', '17',
        'Platinum', '950', 5.20, 3, 1.50,
        85000.00, 145000.00, 'Passed', 'Available', '2026-06-20'

    UNION ALL

    SELECT
        'JW-2026-003', 'PO-2026-003', 'Earrings', 'Standard',
        'White Gold', '18K', 3.80, 2, 0.80,
        55000.00, 95000.00, 'Passed', 'Available', '2026-06-18'

    UNION ALL

    SELECT
        'JW-2026-004', 'PO-2026-004', 'Pendant', 'Standard',
        'Gold', '22K', 4.00, 1, 1.00,
        65000.00, 110000.00, 'Passed', 'Available', '2026-06-22'

    UNION ALL

    SELECT
        'JW-2026-005', 'PO-2026-005', 'Necklace', 'Standard',
        'White Gold', '18K', 12.50, 5, 3.00,
        125000.00, 210000.00, 'Passed', 'Available', '2026-06-30'

    UNION ALL

    SELECT
        'JW-2026-006', 'PO-2026-006', 'Bracelet', 'Medium',
        'Platinum', '950', 15.00, 8, 2.50,
        170000.00, 275000.00, 'Passed', 'Available', '2026-07-05'

    UNION ALL

    SELECT
        'JW-2026-007', 'PO-2026-007', 'Ring', '18',
        'Rose Gold', '18K', 5.00, 1, 1.00,
        65000.00, 125000.00, 'Passed', 'Available', '2026-06-29'

    UNION ALL

    SELECT
        'JW-2026-008', 'PO-2026-008', 'Bangle', 'Medium',
        'Gold', '22K', 10.00, 10, 2.00,
        115000.00, 185000.00, 'Passed', 'Available', '2026-07-03'

    UNION ALL

    SELECT
        'JW-2026-009', 'PO-2026-009', 'Pendant', 'Standard',
        'Platinum', '950', 3.50, 1, 0.75,
        48000.00, 78000.00, 'Passed', 'Available', '2026-07-01'

    UNION ALL

    SELECT
        'JW-2026-010', 'PO-2026-010', 'Jewellery Set', 'Standard',
        'Gold', '18K', 25.00, 12, 4.00,
        220000.00, 350000.00, 'Passed', 'Available', '2026-07-15'
) AS v
JOIN ProductionOrder p
    ON p.ProductionOrderNumber = v.ProductionOrderNumber;

COMMIT;


#link the purchased diamonds to the finished jewellery items in which they were used.
START TRANSACTION;

UPDATE PurchasedDiamond d
JOIN FinishedJewellery f
    ON f.JewellerySerialNumber = CASE d.DiamondID
        WHEN 1 THEN 'JW-2026-001'
        WHEN 2 THEN 'JW-2026-002'
        WHEN 3 THEN 'JW-2026-003'
        WHEN 4 THEN 'JW-2026-004'
        WHEN 5 THEN 'JW-2026-005'
        WHEN 6 THEN 'JW-2026-006'
        WHEN 7 THEN 'JW-2026-007'
        WHEN 8 THEN 'JW-2026-008'
        WHEN 9 THEN 'JW-2026-009'
        WHEN 10 THEN 'JW-2026-010'
    END
SET
    d.FinishedJewelleryID = f.FinishedJewelleryID,
    d.DiamondStatus = 'Used'
WHERE d.DiamondID BETWEEN 1 AND 10;

COMMIT;

SHOW TABLES

#normalisation of tables 

ALTER TABLE DiamondLot
DROP FOREIGN KEY fk_lot_supplier;

ALTER TABLE DiamondLot
DROP COLUMN SupplierID,
DROP COLUMN DiamondType,
DROP COLUMN DiamondShape;

ALTER TABLE PurchasedDiamond
DROP FOREIGN KEY fk_diamond_purchase,
DROP FOREIGN KEY fk_diamond_supplier;

ALTER TABLE PurchasedDiamond
DROP COLUMN PurchaseID,
DROP COLUMN SupplierID,
DROP COLUMN DiamondType,
DROP COLUMN Shape,
DROP COLUMN DateReceived;

ALTER TABLE FinishedJewellery
DROP COLUMN ProductType,
DROP COLUMN ProductSize,
DROP COLUMN MetalType,
DROP COLUMN MetalPurity,
DROP COLUMN TotalDiamondCount,
DROP COLUMN TotalDiamondCaratWeight;

#checking that the tables are still connected after normalisation 
SELECT
    d.DiamondID,
    p.DiamondType,
    p.DiamondShape,
    d.CaratWeight,
    s.SupplierName,
    p.PurchaseDate
FROM PurchasedDiamond d
JOIN DiamondLot l ON d.LotID = l.LotID
JOIN DiamondPurchase p ON l.PurchaseID = p.PurchaseID
JOIN Supplier s ON p.SupplierID = s.SupplierID;


#queries 
#q1 
SELECT
    s.SupplierID,
    s.SupplierName,
    s.Country,
    p.PurchaseID,
    p.PurchaseDate,
    p.DiamondType,
    p.DiamondShape,
    p.RequiredQuantity,
    p.TotalPurchaseCost,
    p.PurchaseStatus
FROM Supplier s
INNER JOIN DiamondPurchase p
    ON s.SupplierID = p.SupplierID
WHERE p.TotalPurchaseCost >
(
    SELECT AVG(TotalPurchaseCost)
    FROM DiamondPurchase
)
ORDER BY
    p.TotalPurchaseCost DESC;

#q2
SELECT
    s.SupplierID,
    s.SupplierName,
    SUM(p.TotalPurchaseCost) AS TotalAmountSpent
FROM Supplier s
INNER JOIN DiamondPurchase p
    ON s.SupplierID = p.SupplierID
GROUP BY
    s.SupplierID,
    s.SupplierName
HAVING
    SUM(p.TotalPurchaseCost) > 200000
ORDER BY
    TotalAmountSpent DESC;

#q3
SELECT
    DiamondType,
    DiamondShape,
    SUM(RequiredQuantity) AS TotalQuantityOrdered,
    SUM(RequiredTotalCaratWeight) AS TotalCaratWeightOrdered
FROM DiamondPurchase
GROUP BY
    DiamondType,
    DiamondShape
ORDER BY
    DiamondType,
    DiamondShape;

#q4
SELECT
    l.LotID,
    l.PurchaseID,
    p.SupplierID,
    p.DiamondType,
    p.DiamondShape,
    l.ReceivedDate,
    l.TotalDiamondsReceived,
    l.TotalCaratWeightReceived,
    l.LotLocation,
    l.LotStatus
FROM DiamondLot l
JOIN DiamondPurchase p
    ON l.PurchaseID = p.PurchaseID
ORDER BY
    l.ReceivedDate;

#q5
SELECT
    d.DiamondID,
    d.LotID,
    l.PurchaseID,
    p.SupplierID,
    p.DiamondType,
    p.DiamondShape,
    d.ColorGrade,
    d.ClarityGrade,
    d.CutGrade,
    d.CaratWeight,
    d.PurchaseCost,
    d.DiamondStatus,
    l.ReceivedDate
FROM PurchasedDiamond d
JOIN DiamondLot l
    ON d.LotID = l.LotID
JOIN DiamondPurchase p
    ON l.PurchaseID = p.PurchaseID
WHERE d.DiamondStatus = 'Available'
ORDER BY
    p.DiamondType,
    p.DiamondShape,
    d.CaratWeight;

#q6
SELECT
    p.DiamondType,
    p.DiamondShape,
    COUNT(d.DiamondID) AS TotalDiamonds,
    SUM(d.CaratWeight) AS TotalCaratWeight,
    AVG(d.CaratWeight) AS AverageCaratWeight,
    SUM(d.PurchaseCost) AS TotalPurchaseCost
FROM PurchasedDiamond d
INNER JOIN DiamondLot l
    ON d.LotID = l.LotID
INNER JOIN DiamondPurchase p
    ON l.PurchaseID = p.PurchaseID
GROUP BY
    p.DiamondType,
    p.DiamondShape
HAVING
    SUM(d.PurchaseCost) > 2000
ORDER BY
    p.DiamondType,
    p.DiamondShape;

#q7
SELECT
    d.DiamondID,
    p.DiamondType,
    p.DiamondShape,
    d.CaratWeight,
    d.DiamondStatus,
    s.SupplierName,
    p.PurchaseID,
    p.PurchaseDate,
    l.LotID,
    l.ReceivedDate,
    l.LotLocation
FROM PurchasedDiamond d
JOIN DiamondLot l
    ON d.LotID = l.LotID
JOIN DiamondPurchase p
    ON l.PurchaseID = p.PurchaseID
JOIN Supplier s
    ON p.SupplierID = s.SupplierID
ORDER BY
    d.DiamondID;

#q8
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(e.EmployeeID) AS NumberOfEmployees
FROM Department d
LEFT JOIN Employee e
    ON d.DepartmentID = e.DepartmentID
GROUP BY
    d.DepartmentID,
    d.DepartmentName
ORDER BY
    NumberOfEmployees DESC;

#q9
SELECT
    e.EmployeeID,
    e.EmployeeNumber,
    e.FirstName,
    e.LastName,
    e.JobTitle,
    e.SkillLevel,
    e.EmploymentStatus,
    d.DepartmentName,
    d.DepartmentLocation
FROM Employee e
JOIN Department d
    ON e.DepartmentID = d.DepartmentID
ORDER BY
    d.DepartmentName,
    e.LastName;

#q10
SELECT
    d.DesignID,
    d.DesignCode,
    d.DesignName,
    d.JewelleryType,
    r.DiamondType,
    r.DiamondShape,
    r.MinimumCaratWeight,
    r.MaximumCaratWeight,
    r.RequiredQuantity,
    r.DiamondPosition,
    r.IsMandatory
FROM JewelleryDesign d
JOIN DesignDiamondRequirement r
    ON d.DesignID = r.DesignID
ORDER BY
    d.DesignID,
    r.DiamondPosition;


#q11
SELECT
    p.ProductionOrderID,
    p.ProductionOrderNumber,
    d.DesignName,
    d.JewelleryType,
    p.QuantityRequired,
    p.ProductSize,
    p.CurrentStage,
    p.StageStatus,
    p.ExpectedCompletionDate,
    e.EmployeeNumber,
    CONCAT(e.FirstName, ' ', e.LastName) AS SupervisorName
FROM ProductionOrder p
INNER JOIN JewelleryDesign d
    ON p.DesignID = d.DesignID
INNER JOIN Employee e
    ON p.SupervisorEmployeeID = e.EmployeeID
WHERE
    p.ProductionStatus = 'In Progress'
    AND p.ExpectedCompletionDate =
    (
        SELECT MIN(p2.ExpectedCompletionDate)
        FROM ProductionOrder p2
        WHERE p2.ProductionStatus = 'In Progress'
    )
ORDER BY
    p.ExpectedCompletionDate;

#q12
SELECT
    f.FinishedJewelleryID,
    f.JewellerySerialNumber,
    jd.DesignName,
    jd.JewelleryType,
    po.ProductSize,
    po.MetalType,
    jd.MetalPurity,
    f.MetalWeight,
    COUNT(pd.DiamondID) AS ActualDiamondsUsed,
    SUM(pd.CaratWeight) AS ActualDiamondCaratWeight,
    f.ManufacturingCost,
    f.WholesalePrice,
    f.QualityStatus,
    f.InventoryStatus
FROM FinishedJewellery f
JOIN ProductionOrder po
    ON f.ProductionOrderID = po.ProductionOrderID
JOIN JewelleryDesign jd
    ON po.DesignID = jd.DesignID
LEFT JOIN PurchasedDiamond pd
    ON f.FinishedJewelleryID = pd.FinishedJewelleryID
GROUP BY
    f.FinishedJewelleryID,
    f.JewellerySerialNumber,
    jd.DesignName,
    jd.JewelleryType,
    po.ProductSize,
    po.MetalType,
    jd.MetalPurity,
    f.MetalWeight,
    f.ManufacturingCost,
    f.WholesalePrice,
    f.QualityStatus,
    f.InventoryStatus;

#resolving many to many relationship between production order and employee because many employees can work in many orders and vice versa 
#for that we create a new table called employeeproductionorder 
CREATE TABLE EmployeeProductionOrder (
    AssignmentID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT NOT NULL,
    ProductionOrderID INT NOT NULL,
    RoleInProduction VARCHAR(100),
    HoursWorked DECIMAL(6,2),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employee(EmployeeID),

    FOREIGN KEY (ProductionOrderID)
        REFERENCES ProductionOrder(ProductionOrderID)
);


#inserting data into employeeproductionorder 
ROLLBACK;

INSERT IGNORE INTO EmployeeProductionOrder
(
    EmployeeID,
    ProductionOrderID,
    RoleInProduction,
    HoursWorked
)
SELECT
    (SELECT EmployeeID
     FROM Employee
     ORDER BY EmployeeID
     LIMIT 1),

    (SELECT ProductionOrderID
     FROM ProductionOrder
     ORDER BY ProductionOrderID
     LIMIT 1),

    'Assembly Worker',
    8.00

UNION ALL

SELECT
    (SELECT EmployeeID
     FROM Employee
     ORDER BY EmployeeID
     LIMIT 1 OFFSET 1),

    (SELECT ProductionOrderID
     FROM ProductionOrder
     ORDER BY ProductionOrderID
     LIMIT 1 OFFSET 1),

    'Assembly Worker',
    6.00

UNION ALL

SELECT
    (SELECT EmployeeID
     FROM Employee
     ORDER BY EmployeeID
     LIMIT 1),

    (SELECT ProductionOrderID
     FROM ProductionOrder
     ORDER BY ProductionOrderID
     LIMIT 1 OFFSET 1),

    'Assembly Worker',
    7.00

UNION ALL

SELECT
    (SELECT EmployeeID
     FROM Employee
     ORDER BY EmployeeID
     LIMIT 1 OFFSET 1),

    (SELECT ProductionOrderID
     FROM ProductionOrder
     ORDER BY ProductionOrderID
     LIMIT 1),

    'Diamond Setter',
    7.50

UNION ALL

SELECT
    (SELECT EmployeeID
     FROM Employee
     ORDER BY EmployeeID
     LIMIT 1 OFFSET 2),

    (SELECT ProductionOrderID
     FROM ProductionOrder
     ORDER BY ProductionOrderID
     LIMIT 1 OFFSET 1),

    'Finishing Specialist',
    6.00

UNION ALL

SELECT
    (SELECT EmployeeID
     FROM Employee
     ORDER BY EmployeeID
     LIMIT 1 OFFSET 2),

    (SELECT ProductionOrderID
     FROM ProductionOrder
     ORDER BY ProductionOrderID
     LIMIT 1 OFFSET 2),

    'Finishing Specialist',
    7.00;

COMMIT;

#q13 for employeeproductionorder 
SELECT
    ep.AssignmentID,
    e.EmployeeNumber,
    e.FirstName,
    e.LastName,
    p.ProductionOrderNumber,
    ep.RoleInProduction,
    ep.HoursWorked
FROM EmployeeProductionOrder ep
JOIN Employee e
    ON ep.EmployeeID = e.EmployeeID
JOIN ProductionOrder p
    ON ep.ProductionOrderID = p.ProductionOrderID;

#demonstrating delete operation 
START TRANSACTION;

INSERT INTO Employee
(
    DepartmentID,
    EmployeeNumber,
    FirstName,
    LastName,
    JobTitle,
    SkillLevel,
    Phone,
    HireDate,
    EmploymentStatus
)
VALUES
(
    1,
    'TEST-DELETE-001',
    'Test',
    'Employee',
    'Temporary Worker',
    'Junior',
    '9999999999',
    '2026-12-14',
    'Active'
);

SELECT *
FROM Employee
WHERE EmployeeNumber = 'TEST-DELETE-001';

DELETE FROM Employee
WHERE EmployeeNumber = 'TEST-DELETE-001';

SELECT *
FROM Employee
WHERE EmployeeNumber = 'TEST-DELETE-001';

COMMIT;

#testing invalid operation
INSERT INTO DiamondPurchase
(
    SupplierID,
    PurchaseDate,
    InvoiceNumber,
    DiamondType,
    DiamondShape,
    RequiredQuantity,
    RequiredTotalCaratWeight,
    TotalPurchaseCost,
    PaymentStatus,
    PurchaseStatus
)
VALUES
(
    9999,
    '2026-12-14',
    'INVALID-001',
    'Natural',
    'Round',
    10,
    5.00,
    25000.00,
    'Pending',
    'Ordered'
);

#test 2 using duplicate values of invalid operations 
INSERT INTO Employee
(
    DepartmentID,
    EmployeeNumber,
    FirstName,
    LastName,
    JobTitle,
    SkillLevel,
    Phone,
    HireDate,
    EmploymentStatus
)
VALUES
(
    1,
    'EMP001',
    'Duplicate',
    'Employee',
    'Worker',
    'Junior',
    '8888888888',
    '2026-12-14',
    'Active'
);

#acid demonstration
#roll back 
#check orignal values 
SELECT
    p.ProductionOrderNumber,
    p.ProductionStatus,
    f.JewellerySerialNumber,
    f.QualityStatus,
    f.InventoryStatus
FROM ProductionOrder p
LEFT JOIN FinishedJewellery f
    ON p.ProductionOrderID = f.ProductionOrderID
WHERE p.ProductionOrderNumber = 'PO-2026-002';

#starting a transaction
START TRANSACTION;

UPDATE ProductionOrder
SET
    CurrentStage = 'Quality Inspection',
    StageStatus = 'Completed',
    ProductionStatus = 'Completed',
    ActualCompletionDate = '2026-12-14'
WHERE ProductionOrderNumber = 'PO-2026-002';

UPDATE FinishedJewellery f
JOIN ProductionOrder p
    ON f.ProductionOrderID = p.ProductionOrderID
SET
    f.QualityStatus = 'Passed',
    f.InventoryStatus = 'Available',
    f.CompletionDate = '2026-12-14'
WHERE p.ProductionOrderNumber = 'PO-2026-002';

#Runing an invalid statement deliberately 
INSERT INTO EmployeeProductionOrder
(
    EmployeeID,
    ProductionOrderID,
    RoleInProduction,
    HoursWorked
)
VALUES
(
    99999,
    99999,
    'Invalid Worker',
    8.00
);
#running rollback 
ROLLBACK;

#running orignal statement again 
SELECT
    p.ProductionOrderNumber,
    p.ProductionStatus,
    f.JewellerySerialNumber,
    f.QualityStatus,
    f.InventoryStatus
FROM ProductionOrder p
LEFT JOIN FinishedJewellery f
    ON p.ProductionOrderID = f.ProductionOrderID
WHERE p.ProductionOrderNumber = 'PO-2026-002';

#consistency 
INSERT INTO DiamondPurchase
(
    SupplierID,
    PurchaseDate,
    InvoiceNumber,
    DiamondType,
    DiamondShape,
    RequiredQuantity,
    RequiredTotalCaratWeight,
    TotalPurchaseCost,
    PaymentStatus,
    PurchaseStatus
)
VALUES
(
    99999,
    '2026-12-14',
    'INVALID-001',
    'Natural',
    'Round',
    10,
    5.00,
    25000.00,
    'Pending',
    'Ordered'
);