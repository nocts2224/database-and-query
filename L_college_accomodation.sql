-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 13, 2025 at 02:18 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `college_accomodation`
--

-- --------------------------------------------------------

--
-- Table structure for table `accommodation_staff`
--

CREATE TABLE `accommodation_staff` (
  `staff_num` varchar(10) NOT NULL,
  `s_fname` varchar(50) NOT NULL,
  `s_lname` varchar(50) NOT NULL,
  `s_street` varchar(100) DEFAULT NULL,
  `s_city` varchar(50) DEFAULT NULL,
  `s_postcode` varchar(10) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `sex` char(1) DEFAULT NULL,
  `position` varchar(50) NOT NULL,
  `location` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accommodation_staff`
--

INSERT INTO `accommodation_staff` (`staff_num`, `s_fname`, `s_lname`, `s_street`, `s_city`, `s_postcode`, `dob`, `sex`, `position`, `location`) VALUES
('S101', 'Robert', 'Green', '1 Manager Way', 'Townsville', 'TS1 1AA', '1965-03-10', 'M', 'Hall Manager', 'Hall A'),
('S102', 'Sara', 'Connor', '2 Office Rd', 'Townsville', 'TS2 2BB', '1975-08-25', 'F', 'Administrative Assistant', 'Accommodation Office'),
('S103', 'James', 'Kirk', '3 Kirk Lane', 'Cityville', 'CS3 3CC', '1970-11-01', 'M', 'Hall Manager', 'Hall B'),
('S104', 'Leia', 'Organa', '4 Clean St', 'Townsville', 'TS4 4DD', '1985-05-19', 'F', 'Cleaner', 'Hall A'),
('S105', 'Hank', 'McCoy', '5 Main St', 'Cityville', 'CS5 5EE', '1960-07-28', 'M', 'Hall Manager', 'Hall C'),
('S106', 'Jane', 'Foster', '6 Flat Ave', 'Metropolis', 'MT6 6FF', '1985-02-14', 'F', 'Flat Inspector', 'Accommodation Office'),
('S107', 'Peter', 'Quill', '7 Quill Pkwy', 'Metropolis', 'MT7 7GG', '1990-12-05', 'M', 'Administrative Assistant', 'Accommodation Office'),
('S108', 'Wanda', 'Maximoff', '8 Wanda Way', 'Suburbia', 'SB8 8HH', '1978-04-12', 'F', 'Hall Manager', 'Hall D'),
('S109', 'Scott', 'Lang', '9 Lang Pl', 'Suburbia', 'SB9 9II', '1982-01-22', 'M', 'Flat Inspector', 'Accommodation Office'),
('S110', 'Carol', 'Danvers', '10 Carol Cir', 'Townsville', 'TS0 0JJ', '1993-06-30', 'F', 'Cleaner', 'Hall B'),
('S111', 'Charles', 'Xavier', '11 Manager Way', 'Townsville', 'TS1 1KK', '1964-03-10', 'M', 'Hall Manager', 'Hall E'),
('S112', 'Bruce', 'Banner', '12 Banner Blv', 'Cityville', 'CS2 2LL', '1955-10-18', 'M', 'Flat Inspector', 'Accommodation Office');

-- --------------------------------------------------------

--
-- Table structure for table `advisor`
--

CREATE TABLE `advisor` (
  `adv_staff_num` varchar(10) NOT NULL,
  `adv_fname` varchar(50) NOT NULL,
  `adv_lname` varchar(50) NOT NULL,
  `position` varchar(50) DEFAULT NULL,
  `dept_name` varchar(50) DEFAULT NULL,
  `tel_num` varchar(20) DEFAULT NULL,
  `room_num` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `advisor`
--

INSERT INTO `advisor` (`adv_staff_num`, `adv_fname`, `adv_lname`, `position`, `dept_name`, `tel_num`, `room_num`) VALUES
('A201', 'Alice', 'Smith', 'Lecturer', 'CS', '555-2001', 'C101'),
('A202', 'Bob', 'Johnson', 'Senior Lecturer', 'Math', '555-2002', 'M202'),
('A203', 'Eve', 'Brown', 'Professor', 'Physics', '555-2003', 'P303'),
('A204', 'David', 'Lee', 'Lecturer', 'English', '555-2004', 'E404'),
('A205', 'Fiona', 'Chen', 'Senior Lecturer', 'History', '555-2005', 'H505'),
('A206', 'George', 'Hale', 'Lecturer', 'Biology', '555-2006', 'B606'),
('A207', 'Hannah', 'Wong', 'Professor', 'CS', '555-2007', 'C102'),
('A208', 'Ian', 'Clark', 'Lecturer', 'Math', '555-2008', 'M203'),
('A209', 'Julia', 'Scott', 'Senior Lecturer', 'English', '555-2009', 'E405'),
('A210', 'Kevin', 'Lopez', 'Professor', 'Biology', '555-2010', 'B607');

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_num` varchar(10) NOT NULL,
  `course_title` varchar(100) NOT NULL,
  `course_leader` varchar(100) DEFAULT NULL,
  `tel_num` varchar(20) DEFAULT NULL,
  `room_num` varchar(20) DEFAULT NULL,
  `dept_name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_num`, `course_title`, `course_leader`, `tel_num`, `room_num`, `dept_name`) VALUES
('BI201', 'Cell Biology (Yr 2)', 'George Hale', '555-2006', 'B606', 'Biology'),
('BI402', 'Biochemistry (PG)', 'Kevin Lopez', '555-2010', 'B607', 'Biology'),
('CS101', 'Intro to CS (Yr 1)', 'Alice Smith', '555-2001', 'C101', 'CS'),
('CS404', 'Database Systems (PG)', 'Hannah Wong', '555-2007', 'C102', 'CS'),
('EN101', 'Creative Writing (Yr 1)', 'David Lee', '555-2004', 'E404', 'English'),
('EN305', 'Shakespeare (Yr 3)', 'Julia Scott', '555-2009', 'E405', 'English'),
('HI401', 'Modern History (PG)', 'Fiona Chen', '555-2005', 'H505', 'History'),
('MA101', 'Linear Algebra (Yr 1)', 'Ian Clark', '555-2008', 'M203', 'Math'),
('MA202', 'Advanced Calculus (Yr 2)', 'Bob Johnson', '555-2002', 'M202', 'Math'),
('PH303', 'Quantum Physics (Yr 3)', 'Eve Brown', '555-2003', 'P303', 'Physics');

-- --------------------------------------------------------

--
-- Table structure for table `flat_inspection`
--

CREATE TABLE `flat_inspection` (
  `flat_num` int(11) NOT NULL,
  `staff_num` varchar(10) NOT NULL,
  `date_of_inspection` date NOT NULL,
  `satisfactory_condition` char(3) DEFAULT NULL,
  `comments` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flat_inspection`
--

INSERT INTO `flat_inspection` (`flat_num`, `staff_num`, `date_of_inspection`, `satisfactory_condition`, `comments`) VALUES
(1, 'S106', '2025-10-01', 'Yes', 'All good.'),
(1, 'S106', '2026-01-10', 'No', 'Kitchen sink dirty, minor damage to furniture.'),
(2, 'S109', '2025-10-05', 'Yes', 'Excellent condition.'),
(2, 'S112', '2026-02-01', 'Yes', 'Minor wear and tear.'),
(3, 'S106', '2025-10-10', 'No', 'Loud music complaint, condition is poor.'),
(3, 'S109', '2026-03-05', 'Yes', 'Condition improved after warning.'),
(4, 'S106', '2026-04-01', 'Yes', 'Needs new lightbulb in room R2.'),
(4, 'S112', '2025-10-15', 'Yes', 'Satisfactory.'),
(5, 'S109', '2025-10-20', 'Yes', 'Very clean.'),
(6, 'S112', '2026-04-15', 'No', 'Damage to a bedroom door.');

-- --------------------------------------------------------

--
-- Table structure for table `flat_room`
--

CREATE TABLE `flat_room` (
  `place_num` int(11) NOT NULL,
  `flat_num` int(11) NOT NULL,
  `room_num` varchar(20) NOT NULL,
  `monthly_rent` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flat_room`
--

INSERT INTO `flat_room` (`place_num`, `flat_num`, `room_num`, `monthly_rent`) VALUES
(6001, 1, 'R1', 400.00),
(6002, 1, 'R2', 400.00),
(6003, 1, 'R3', 400.00),
(6004, 1, 'R4', 400.00),
(7001, 2, 'R1', 420.00),
(7002, 2, 'R2', 420.00),
(7003, 2, 'R3', 420.00),
(8001, 3, 'R1', 410.00),
(8002, 3, 'R2', 410.00),
(8003, 3, 'R3', 410.00),
(9001, 4, 'R1', 430.00),
(9002, 4, 'R2', 430.00);

-- --------------------------------------------------------

--
-- Table structure for table `hall_of_residence`
--

CREATE TABLE `hall_of_residence` (
  `hall_name` varchar(50) NOT NULL,
  `hall_address` varchar(150) DEFAULT NULL,
  `hall_tel_num` varchar(20) DEFAULT NULL,
  `manager_staff_num` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hall_of_residence`
--

INSERT INTO `hall_of_residence` (`hall_name`, `hall_address`, `hall_tel_num`, `manager_staff_num`) VALUES
('Hall A', '45 North St, Townsville', '555-1001', 'S101'),
('Hall B', '80 South Rd, Cityville', '555-1002', 'S103'),
('Hall C', '15 East Ave, Cityville', '555-1003', 'S105'),
('Hall D', '33 West Pkwy, Suburbia', '555-1004', 'S108'),
('Hall E', '99 Central Blvd, Townsville', '555-1005', 'S111'),
('Hall F', '80 East St, Victoria', '555-1006', 'S107'),
('Hall G', '90 River Rd, Overgrown', '555-1007', 'S106'),
('Hall H', '25 East Ave, Woodsville', '555-1008', 'S109'),
('Hall I', '33 West Tunisia, Sakura', '555-1009', 'S108'),
('Hall J', '55 Central Blvd, SkiTown', '555-10010', 'S110');

-- --------------------------------------------------------

--
-- Table structure for table `hall_room`
--

CREATE TABLE `hall_room` (
  `place_num` int(11) NOT NULL,
  `hall_name` varchar(50) NOT NULL,
  `room_num` varchar(20) NOT NULL,
  `monthly_rent` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hall_room`
--

INSERT INTO `hall_room` (`place_num`, `hall_name`, `room_num`, `monthly_rent`) VALUES
(1001, 'Hall A', 'A101', 450.00),
(1002, 'Hall A', 'A102', 450.00),
(1003, 'Hall A', 'A103', 450.00),
(1004, 'Hall A', 'A104', 450.00),
(2001, 'Hall B', 'B201', 480.00),
(2002, 'Hall B', 'B202', 480.00),
(2003, 'Hall B', 'B203', 480.00),
(3001, 'Hall C', 'C301', 500.00),
(3002, 'Hall C', 'C302', 500.00),
(4001, 'Hall D', 'D401', 470.00),
(5001, 'Hall E', 'E501', 520.00),
(5002, 'Hall E', 'E502', 520.00);

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `invoice_num` int(11) NOT NULL,
  `lease_num` int(11) NOT NULL,
  `semester` varchar(20) NOT NULL,
  `payment_due` decimal(10,2) NOT NULL,
  `date_paid` date DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT NULL,
  `date_reminder1` date DEFAULT NULL,
  `date_reminder2` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`invoice_num`, `lease_num`, `semester`, `payment_due`, `date_paid`, `payment_method`, `date_reminder1`, `date_reminder2`) VALUES
(1001, 100, 'Semester 1', 450.00, '2025-08-15', 'Visa', NULL, NULL),
(1002, 100, 'Semester 2', 450.00, '2026-01-05', 'Cash', NULL, NULL),
(1003, 100, 'Summer Semester', 450.00, NULL, NULL, '2026-06-01', '2026-06-15'),
(1011, 101, 'Semester 1', 400.00, '2025-08-20', 'Cheque', NULL, NULL),
(1012, 101, 'Semester 2', 400.00, NULL, NULL, '2026-01-01', '2026-01-15'),
(1021, 102, 'Semester 1', 480.00, '2025-08-10', 'Visa', NULL, NULL),
(1022, 102, 'Semester 2', 480.00, '2026-01-01', 'Visa', NULL, NULL),
(1023, 102, 'Summer Semester', 480.00, '2026-06-05', 'Cash', NULL, NULL),
(1031, 103, 'Semester 1', 500.00, '2025-09-01', 'Visa', NULL, NULL),
(1041, 104, 'Semester 1', 420.00, '2025-08-18', 'Cheque', NULL, NULL),
(1042, 104, 'Semester 2', 420.00, '2026-01-10', 'Visa', NULL, NULL),
(1051, 105, 'Semester 1', 480.00, '2025-08-25', 'Cash', NULL, NULL),
(1052, 105, 'Semester 2', 480.00, '2026-01-15', 'Cash', NULL, NULL),
(1053, 105, 'Summer Semester', 480.00, '2026-06-10', 'Visa', NULL, NULL),
(1061, 106, 'Semester 1', 410.00, '2025-09-05', 'Visa', NULL, NULL),
(1062, 106, 'Semester 2', 410.00, '2026-01-05', 'Visa', NULL, NULL),
(1071, 107, 'Semester 1', 430.00, '2025-08-28', 'Cheque', NULL, NULL),
(1081, 108, 'Semester 1', 500.00, '2025-08-25', 'Cash', NULL, NULL),
(1082, 108, 'Semester 2', 500.00, '2026-01-15', 'Cash', NULL, NULL),
(1091, 109, 'Semester 1', 400.00, '2026-09-10', 'Visa', NULL, NULL),
(1092, 109, 'Semester 2', 400.00, NULL, NULL, '2027-01-01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lease`
--

CREATE TABLE `lease` (
  `lease_num` int(11) NOT NULL,
  `matric_num` varchar(10) NOT NULL,
  `place_num` int(11) NOT NULL,
  `duration_semesters` int(11) NOT NULL,
  `date_entry` date NOT NULL,
  `date_leave` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lease`
--

INSERT INTO `lease` (`lease_num`, `matric_num`, `place_num`, `duration_semesters`, `date_entry`, `date_leave`) VALUES
(100, 'M2025001', 1001, 3, '2025-09-01', '2026-08-31'),
(101, 'M2025002', 6001, 2, '2025-09-01', '2026-05-31'),
(102, 'M2025003', 2001, 3, '2025-09-01', '2026-08-31'),
(103, 'M2025005', 3001, 1, '2025-09-01', '2025-12-31'),
(104, 'M2025006', 7001, 2, '2025-09-01', '2026-05-31'),
(105, 'M2025007', 2002, 3, '2025-09-01', '2026-08-31'),
(106, 'M2025009', 8001, 2, '2025-09-01', '2026-05-31'),
(107, 'M2025010', 9001, 1, '2025-09-01', '2025-12-31'),
(108, 'M2025012', 3002, 2, '2025-09-01', '2026-05-31'),
(109, 'M2025002', 6002, 2, '2026-09-01', '2027-05-31'),
(110, 'M2025003', 2003, 3, '2026-09-01', '2027-08-31'),
(111, 'M2025009', 8002, 3, '2026-09-01', '2027-08-31');

-- --------------------------------------------------------

--
-- Table structure for table `next_of_kin`
--

CREATE TABLE `next_of_kin` (
  `matric_num` varchar(10) NOT NULL,
  `kin_name` varchar(100) NOT NULL,
  `relationship` varchar(50) DEFAULT NULL,
  `k_street` varchar(100) DEFAULT NULL,
  `k_city` varchar(50) DEFAULT NULL,
  `k_postcode` varchar(10) DEFAULT NULL,
  `tel_num` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `next_of_kin`
--

INSERT INTO `next_of_kin` (`matric_num`, `kin_name`, `relationship`, `k_street`, `k_city`, `k_postcode`, `tel_num`) VALUES
('M2025001', 'Beru Sky', 'Mother', '10 Home St', 'London', 'L1 1LD', '555-3001'),
('M2025001', 'Owen Sky', 'Father', '10 Home St', 'London', 'L1 1LD', '555-3001'),
('M2025002', 'Bail Org', 'Father', '20 Far Ave', 'New York', 'NY2 2NY', '555-3002'),
('M2025003', 'Val Solo', 'Sister', '30 Core Rd', 'Glasgow', 'G3 3GS', '555-3003'),
('M2025004', 'Kashyyyk Kin', 'Uncle', '40 Forest Pl', 'Bristol', 'B4 4BD', '555-3004'),
('M2025005', 'Zorba Hutt', 'Brother', '50 Desert Ln', 'Edinburgh', 'E5 5EH', '555-3005'),
('M2025006', 'Sithis Cal', 'Father', '60 Cloud St', 'Cardiff', 'C6 6CD', '555-3006'),
('M2025007', 'Shara Bey', 'Mother', '70 Fighter Way', 'London', 'L7 7LD', '555-3007'),
('M2025008', 'Unkar Jedi', 'Guardian', '80 Scavenger Rd', 'Manchester', 'M8 8MN', '555-3008'),
('M2025009', 'FN-2187 Mom', 'Mother', '90 Trooper Ave', 'Birmingham', 'B9 9BH', '555-3009'),
('M2025010', 'Ben Ren', 'Father', '100 Dark Ln', 'Liverpool', 'L0 0LL', '555-3010'),
('M2025011', 'Ello Asty', 'Mother', '110 Castle Rd', 'London', 'L1 1LZ', '555-3011');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `matric_num` varchar(10) NOT NULL,
  `adv_staff_num` varchar(10) DEFAULT NULL,
  `course_num` varchar(10) DEFAULT NULL,
  `s_fname` varchar(50) NOT NULL,
  `s_lname` varchar(50) NOT NULL,
  `s_street` varchar(100) DEFAULT NULL,
  `s_city` varchar(50) DEFAULT NULL,
  `s_postcode` varchar(10) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `sex` char(1) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  `smoker` char(3) DEFAULT NULL,
  `special_needs` text DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `current_status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`matric_num`, `adv_staff_num`, `course_num`, `s_fname`, `s_lname`, `s_street`, `s_city`, `s_postcode`, `dob`, `sex`, `category`, `nationality`, `smoker`, `special_needs`, `comments`, `current_status`) VALUES
('M2025001', 'A201', 'CS101', 'Luke', 'Sky', '10 Home St', 'London', 'L1 1LD', '2005-01-15', 'M', 'First Year Undergraduate', 'British', 'No', NULL, 'Placed in Hall A.', 'Placed'),
('M2025002', 'A202', 'MA202', 'Leia', 'Org', '20 Far Ave', 'New York', 'NY2 2NY', '2004-03-20', 'F', 'Second Year Undergraduate', 'American', 'No', NULL, 'Placed in Flat 1.', 'Placed'),
('M2025003', 'A203', 'PH303', 'Han', 'Solo', '30 Core Rd', 'Glasgow', 'G3 3GS', '2003-07-25', 'M', 'Third Year Undergraduate', 'British', 'Yes', 'Hearing Impaired', NULL, 'Placed'),
('M2025004', 'A204', 'EN101', 'Chew', 'Bacca', '40 Forest Pl', 'Bristol', 'B4 4BD', '2005-11-05', 'M', 'First Year Undergraduate', 'Wookiee', 'No', NULL, 'Waiting for Hall D.', 'Waiting'),
('M2025005', 'A205', 'HI401', 'Jabba', 'Hutt', '50 Desert Ln', 'Edinburgh', 'E5 5EH', '1995-10-01', 'M', 'Postgraduate', 'Hutt', 'Yes', 'Mobility Issues', 'Requires ground floor.', 'Placed'),
('M2025006', 'A206', 'BI201', 'Lando', 'Calrissian', '60 Cloud St', 'Cardiff', 'C6 6CD', '2004-05-18', 'M', 'Second Year Undergraduate', 'American', 'No', NULL, 'Placed in Flat 2.', 'Placed'),
('M2025007', 'A207', 'CS404', 'Poe', 'Dameron', '70 Fighter Way', 'London', 'L7 7LD', '1998-09-22', 'M', 'Postgraduate', 'British', 'No', NULL, 'Placed in Hall B.', 'Placed'),
('M2025008', 'A208', 'MA101', 'Rey', 'Jedi', '80 Scavenger Rd', 'Manchester', 'M8 8MN', '2005-02-14', 'F', 'First Year Undergraduate', 'British', 'No', NULL, 'Waiting for Flat 3.', 'Waiting'),
('M2025009', 'A209', 'EN305', 'Finn', 'Storm', '90 Trooper Ave', 'Birmingham', 'B9 9BH', '2003-04-10', 'M', 'Third Year Undergraduate', 'British', 'No', NULL, 'Placed in Flat 3.', 'Placed'),
('M2025010', 'A210', 'BI402', 'Kylo', 'Ren', '100 Dark Ln', 'Liverpool', 'L0 0LL', '1999-06-01', 'M', 'Postgraduate', 'American', 'No', NULL, 'Placed in Flat 4.', 'Placed'),
('M2025011', 'A201', 'CS101', 'Maz', 'Kanata', '110 Castle Rd', 'London', 'L1 1LZ', '2005-08-01', 'F', 'First Year Undergraduate', 'British', 'No', NULL, NULL, 'Waiting'),
('M2025012', 'A202', 'MA202', 'Sheev', 'Emperor', '120 Throne St', 'Vienna', 'V1 1VV', '2004-12-12', 'M', 'Second Year Undergraduate', 'Austrian', 'Yes', NULL, 'Placed in Hall C.', 'Placed');

-- --------------------------------------------------------

--
-- Table structure for table `student_flat`
--

CREATE TABLE `student_flat` (
  `flat_num` int(11) NOT NULL,
  `f_address` varchar(150) DEFAULT NULL,
  `num_bedrooms` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_flat`
--

INSERT INTO `student_flat` (`flat_num`, `f_address`, `num_bedrooms`) VALUES
(1, '12 High St, Metropolis', 5),
(2, '18 Bridge Rd, Metropolis', 3),
(3, '25 Quiet Lane, Suburbia', 4),
(4, '8 River Walk, Townsville', 3),
(5, '10 Green Way, Cityville', 4),
(6, '15 Oak Lane, Townsville', 2),
(7, '22 Elm Street, Metropolis', 3),
(8, '50 Pine Road, Suburbia', 5),
(9, '9 Willow Ave, Cityville', 2),
(10, '35 Cedar Pl, Metropolis', 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accommodation_staff`
--
ALTER TABLE `accommodation_staff`
  ADD PRIMARY KEY (`staff_num`);

--
-- Indexes for table `advisor`
--
ALTER TABLE `advisor`
  ADD PRIMARY KEY (`adv_staff_num`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_num`);

--
-- Indexes for table `flat_inspection`
--
ALTER TABLE `flat_inspection`
  ADD PRIMARY KEY (`flat_num`,`staff_num`,`date_of_inspection`),
  ADD KEY `staff_num` (`staff_num`);

--
-- Indexes for table `flat_room`
--
ALTER TABLE `flat_room`
  ADD PRIMARY KEY (`place_num`),
  ADD KEY `flat_num` (`flat_num`);

--
-- Indexes for table `hall_of_residence`
--
ALTER TABLE `hall_of_residence`
  ADD PRIMARY KEY (`hall_name`),
  ADD KEY `manager_staff_num` (`manager_staff_num`);

--
-- Indexes for table `hall_room`
--
ALTER TABLE `hall_room`
  ADD PRIMARY KEY (`place_num`),
  ADD KEY `hall_name` (`hall_name`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`invoice_num`),
  ADD KEY `lease_num` (`lease_num`);

--
-- Indexes for table `lease`
--
ALTER TABLE `lease`
  ADD PRIMARY KEY (`lease_num`),
  ADD KEY `matric_num` (`matric_num`);

--
-- Indexes for table `next_of_kin`
--
ALTER TABLE `next_of_kin`
  ADD PRIMARY KEY (`matric_num`,`kin_name`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`matric_num`),
  ADD KEY `adv_staff_num` (`adv_staff_num`),
  ADD KEY `course_num` (`course_num`);

--
-- Indexes for table `student_flat`
--
ALTER TABLE `student_flat`
  ADD PRIMARY KEY (`flat_num`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `flat_inspection`
--
ALTER TABLE `flat_inspection`
  ADD CONSTRAINT `flat_inspection_ibfk_1` FOREIGN KEY (`flat_num`) REFERENCES `student_flat` (`flat_num`),
  ADD CONSTRAINT `flat_inspection_ibfk_2` FOREIGN KEY (`staff_num`) REFERENCES `accommodation_staff` (`staff_num`);

--
-- Constraints for table `flat_room`
--
ALTER TABLE `flat_room`
  ADD CONSTRAINT `flat_room_ibfk_1` FOREIGN KEY (`flat_num`) REFERENCES `student_flat` (`flat_num`);

--
-- Constraints for table `hall_of_residence`
--
ALTER TABLE `hall_of_residence`
  ADD CONSTRAINT `hall_of_residence_ibfk_1` FOREIGN KEY (`manager_staff_num`) REFERENCES `accommodation_staff` (`staff_num`);

--
-- Constraints for table `hall_room`
--
ALTER TABLE `hall_room`
  ADD CONSTRAINT `hall_room_ibfk_1` FOREIGN KEY (`hall_name`) REFERENCES `hall_of_residence` (`hall_name`);

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_ibfk_1` FOREIGN KEY (`lease_num`) REFERENCES `lease` (`lease_num`);

--
-- Constraints for table `lease`
--
ALTER TABLE `lease`
  ADD CONSTRAINT `lease_ibfk_1` FOREIGN KEY (`matric_num`) REFERENCES `student` (`matric_num`);

--
-- Constraints for table `next_of_kin`
--
ALTER TABLE `next_of_kin`
  ADD CONSTRAINT `next_of_kin_ibfk_1` FOREIGN KEY (`matric_num`) REFERENCES `student` (`matric_num`);

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `student_ibfk_1` FOREIGN KEY (`adv_staff_num`) REFERENCES `advisor` (`adv_staff_num`),
  ADD CONSTRAINT `student_ibfk_2` FOREIGN KEY (`course_num`) REFERENCES `course` (`course_num`);

  -- --------------------------------------------------------
-- Stored Procedures for Queries A to N
-- --------------------------------------------------------
DELIMITER $$

CREATE PROCEDURE A()
BEGIN
    SELECT staff_num, CONCAT(s_fname, ' ', s_lname) AS full_name, position
    FROM accommodation_staff;
END $$

CREATE PROCEDURE B()
BEGIN
    SELECT s.matric_num,
           CONCAT(s.s_fname, ' ', s.s_lname) AS student_name,
           CONCAT(a.adv_fname, ' ', a.adv_lname) AS advisor_name
    FROM student s
    LEFT JOIN advisor a ON s.adv_staff_num = a.adv_staff_num;
END $$

CREATE PROCEDURE C()
BEGIN
    SELECT s.matric_num, s.s_fname, s.s_lname,
           l.place_num, hr.hall_name
    FROM student s
    JOIN lease l ON s.matric_num = l.matric_num
    JOIN hall_room hr ON l.place_num = hr.place_num;
END $$

CREATE PROCEDURE D()
BEGIN
    SELECT fi.flat_num, fi.date_of_inspection,
           CONCAT(st.s_fname, ' ', st.s_lname) AS inspector,
           fi.satisfactory_condition, fi.comments
    FROM flat_inspection fi
    JOIN accommodation_staff st ON fi.staff_num = st.staff_num;
END $$

CREATE PROCEDURE E()
BEGIN
    SELECT invoice_num, lease_num, semester, payment_due
    FROM invoice
    WHERE date_paid IS NULL;
END $$

CREATE PROCEDURE F()
BEGIN
    SELECT hall_name, COUNT(*) AS room_count
    FROM hall_room
    GROUP BY hall_name;
END $$

CREATE PROCEDURE G()
BEGIN
    SELECT matric_num, s_fname, s_lname
    FROM student
    WHERE smoker = 'Yes';
END $$

CREATE PROCEDURE H()
BEGIN
    SELECT s.matric_num,
           CONCAT(s.s_fname, ' ', s.s_lname) AS student_name,
           k.kin_name, k.relationship, k.tel_num
    FROM student s
    LEFT JOIN next_of_kin k ON s.matric_num = k.matric_num
    ORDER BY s.matric_num;
END $$

CREATE PROCEDURE I()
BEGIN
    SELECT s.matric_num,
           CONCAT(s.s_fname, ' ', s.s_lname) AS student_name,
           SUM(i.payment_due) AS total_rent
    FROM student s
    JOIN lease l ON s.matric_num = l.matric_num
    JOIN invoice i ON l.lease_num = i.lease_num
    GROUP BY s.matric_num;
END $$

CREATE PROCEDURE J()
BEGIN
    SELECT h.hall_name,
           CONCAT(st.s_fname, ' ', st.s_lname) AS hall_manager
    FROM hall_of_residence h
    JOIN accommodation_staff st ON h.manager_staff_num = st.staff_num;
END $$

CREATE PROCEDURE K()
BEGIN
    SELECT place_num, hall_name AS building, room_num, monthly_rent
    FROM hall_room
    WHERE monthly_rent > 450
    UNION
    SELECT place_num, CONCAT('Flat ', flat_num), room_num, monthly_rent
    FROM flat_room
    WHERE monthly_rent > 450;
END $$

CREATE PROCEDURE L()
BEGIN
    SELECT matric_num, s_fname, s_lname, current_status
    FROM student
    WHERE current_status = 'Waiting';
END $$

CREATE PROCEDURE M()
BEGIN
    SELECT c.course_title,
           CONCAT(a.adv_fname, ' ', a.adv_lname) AS course_leader,
           c.dept_name
    FROM course c
    JOIN advisor a ON c.course_leader = CONCAT(a.adv_fname, ' ', a.adv_lname);
END $$

CREATE PROCEDURE N()
BEGIN
    SELECT flat_num, COUNT(*) AS inspection_count
    FROM flat_inspection
    GROUP BY flat_num;
END $$

DELIMITER ;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
