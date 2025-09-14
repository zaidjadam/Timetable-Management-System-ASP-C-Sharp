-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 25, 2020 at 08:08 PM
-- Server version: 10.1.37-MariaDB
-- PHP Version: 5.6.39

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `timetable_management_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `city`
--

CREATE TABLE `city` (
  `city_id` int(10) UNSIGNED NOT NULL,
  `city_name` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `city`
--

INSERT INTO `city` (`city_id`, `city_name`) VALUES
(1, 'Mumbai'),
(2, 'Delhi'),
(3, 'Chenai'),
(4, 'Banglore'),
(5, 'Varanasi'),
(6, 'Kolkatta');

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `country_id` int(11) NOT NULL,
  `country_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`country_id`, `country_name`) VALUES
(1, 'India'),
(2, 'USA');

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_id` int(11) NOT NULL,
  `course_name` varchar(255) NOT NULL,
  `course_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_id`, `course_name`, `course_description`) VALUES
(1, 'BCA', 'Bachlore of Computer Application'),
(2, 'MCA', 'Master of Computer Application'),
(3, 'B.Sc IT', 'Bachlore of Science Information Technology'),
(4, 'M.Sc IT', 'Master of Science Information Technology');

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `faculty_id` int(11) NOT NULL,
  `faculty_username` varchar(255) NOT NULL,
  `faculty_password` varchar(255) NOT NULL,
  `faculty_name` varchar(255) NOT NULL,
  `faculty_add1` varchar(255) NOT NULL,
  `faculty_add2` varchar(255) NOT NULL,
  `faculty_city` varchar(255) NOT NULL,
  `faculty_state` varchar(255) NOT NULL,
  `faculty_country` varchar(255) NOT NULL,
  `faculty_email` varchar(255) NOT NULL,
  `faculty_mobile` varchar(255) NOT NULL,
  `faculty_gender` varchar(255) NOT NULL,
  `faculty_dob` varchar(255) NOT NULL,
  `faculty_details` text NOT NULL,
  `faculty_photo` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`faculty_id`, `faculty_username`, `faculty_password`, `faculty_name`, `faculty_add1`, `faculty_add2`, `faculty_city`, `faculty_state`, `faculty_country`, `faculty_email`, `faculty_mobile`, `faculty_gender`, `faculty_dob`, `faculty_details`, `faculty_photo`) VALUES
(4, 'faculty', 'test', 'Kaushal Kishore', 'House no : 768', 'Sector 2B', '1', '1', '1', 'kaushal.rahuljaiswal@gmail.com', '987654321', 'Male', '12 january, 2013', 'asdfdsaf', 'c1.jpg'),
(6, 'kaushal', 'test', 'Atul Kumar', 'House no : 712', 'Sector 2A', '3', '2', '1', 'atul@gmail.com', '987654321', 'lkjkl', '10 June,2016', 'asdf', 'c2.jpg'),
(7, 'priya', 'test', 'Amit Kumar', 'House no : 768', 'Sector 2B', '3', '1', '1', 'amit@gmail.com', '9324324546', '', '26 December,2015', '', 'c3.jpg'),
(8, 'teacher', 'test', 'Suman Singh', 'House no : 768', 'Sector 2A', '4', '2', '1', 'suman@gmail.com', '987654321', '', '13 January,1961', '', 'c4.jpg'),
(10, 'aman', 'test', 'Manasa', 'New Delhi', 'India', '1', '2', '1', 'manasa@gmail.com', '9876543212', '', '18 January,1968', '', 'c6.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `room`
--

CREATE TABLE `room` (
  `room_id` int(11) NOT NULL,
  `room_user_id` varchar(255) NOT NULL,
  `room_title` varchar(255) NOT NULL,
  `room_description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `room`
--

INSERT INTO `room` (`room_id`, `room_user_id`, `room_title`, `room_description`) VALUES
(1, '4', 'Room 101', 'Room 101'),
(2, '4', 'Room 102', 'Room 102'),
(3, '4', 'Room 103', 'Room 103'),
(4, '4', 'Room 104', 'Room 104'),
(5, '4', 'Room 105', 'Room 105'),
(6, '4', 'Room 106', 'Room 106'),
(7, '4', 'Room 107', 'Room 107'),
(8, '4', 'Room 108', 'Room 108'),
(9, '4', 'Room 109', 'Room 106');

-- --------------------------------------------------------

--
-- Table structure for table `state`
--

CREATE TABLE `state` (
  `state_id` int(11) NOT NULL,
  `state_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `state`
--

INSERT INTO `state` (`state_id`, `state_name`) VALUES
(1, 'Maharastra'),
(2, 'Gujrat'),
(3, 'Bihar'),
(4, 'Uttar Pradesh'),
(5, 'Delhi'),
(6, 'Haryana');

-- --------------------------------------------------------

--
-- Table structure for table `subject`
--

CREATE TABLE `subject` (
  `subject_id` int(11) NOT NULL,
  `subject_course_id` varchar(255) NOT NULL,
  `subject_title` varchar(255) NOT NULL,
  `subject_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `subject`
--

INSERT INTO `subject` (`subject_id`, `subject_course_id`, `subject_title`, `subject_description`) VALUES
(1, '1', 'C langauge', 'C langauge'),
(2, '1', 'Data Structure', 'Data Structure'),
(3, '1', 'C++ Language', 'C++ Language'),
(4, '1', 'PHP Langauge', 'PHP Langauge'),
(5, '1', 'Software Engineering', 'Software Engineering'),
(6, '1', 'SAD', 'System Analysys and Designing');

-- --------------------------------------------------------

--
-- Table structure for table `timeslot`
--

CREATE TABLE `timeslot` (
  `timeslot_id` int(11) NOT NULL,
  `timeslot_name` varchar(255) NOT NULL,
  `timeslot_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `timeslot`
--

INSERT INTO `timeslot` (`timeslot_id`, `timeslot_name`, `timeslot_description`) VALUES
(1, '09:00-10:00', '09:00 AM to 10:00 AM'),
(2, '10:00-11:00', '10:00 AM to 11:00 AM'),
(3, '11:00-12:00', '11:00 AM to 12:00 PM'),
(4, '12:00-13:00', '12:00 PM to 01:00 PM'),
(5, '13:00-14:00', '01:00 PM to 02:00 PM'),
(7, '14:00-15:00', '02:00 PM to 03:00 PM'),
(8, '15:00-16:00', '03:00 PM to 04:00 PM'),
(9, '16:00-17:00', '04:00 PM to 05:00 PM');

-- --------------------------------------------------------

--
-- Table structure for table `timetable`
--

CREATE TABLE `timetable` (
  `timetable_id` int(11) NOT NULL,
  `timetable_faculty_id` varchar(255) NOT NULL,
  `timetable_room_id` varchar(255) NOT NULL,
  `timetable_subject_id` varchar(255) NOT NULL,
  `timetable_from_date` varchar(255) NOT NULL,
  `timetable_timeslot_id` varchar(255) NOT NULL,
  `timetable_description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `timetable`
--

INSERT INTO `timetable` (`timetable_id`, `timetable_faculty_id`, `timetable_room_id`, `timetable_subject_id`, `timetable_from_date`, `timetable_timeslot_id`, `timetable_description`) VALUES
(12, '4', '1', '2', '2020-04-08', '1', 'Class of Data Structure'),
(13, '4', '1', '2', '2020-04-09', '1', 'Class of Data Structure'),
(14, '4', '1', '2', '2020-04-12', '1', 'Class of Data Structure'),
(16, '7', '1', '2', '2020-04-04', '3', 'Class of C Language'),
(17, '7', '1', '2', '2020-04-14', '3', 'Class of C Language'),
(18, '7', '1', '2', '2018-02-07', '3', 'Class of C Language'),
(19, '7', '1', '2', '2018-02-08', '3', 'Class of C Language'),
(20, '7', '1', '2', '2018-02-10', '3', 'Class of C Language'),
(21, '7', '1', '2', '2018-02-09', '3', 'Class of C Language'),
(22, '2', '2', '2', '0000-00-00', '2', '2');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL,
  `user_level_id` varchar(255) DEFAULT NULL,
  `user_username` varchar(255) DEFAULT NULL,
  `user_password` varchar(255) DEFAULT NULL,
  `user_name` varchar(255) NOT NULL,
  `user_add1` varchar(255) NOT NULL,
  `user_add2` varchar(255) NOT NULL,
  `user_city` varchar(255) NOT NULL,
  `user_state` varchar(255) NOT NULL,
  `user_country` varchar(255) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `user_mobile` varchar(255) NOT NULL,
  `user_gender` varchar(255) NOT NULL,
  `user_dob` varchar(255) NOT NULL,
  `user_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `user_level_id`, `user_username`, `user_password`, `user_name`, `user_add1`, `user_add2`, `user_city`, `user_state`, `user_country`, `user_email`, `user_mobile`, `user_gender`, `user_dob`, `user_image`) VALUES
(11, '1', 'admin', 'test', 'Aman Singh', 'Sector 120', 'Circel Road', '1', '1', '2', 'aman@gmail.com', '8978765654', '', '12 May,1999', '28bdc83.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `city`
--
ALTER TABLE `city`
  ADD PRIMARY KEY (`city_id`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`country_id`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_id`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD PRIMARY KEY (`faculty_id`);

--
-- Indexes for table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`room_id`);

--
-- Indexes for table `state`
--
ALTER TABLE `state`
  ADD PRIMARY KEY (`state_id`);

--
-- Indexes for table `subject`
--
ALTER TABLE `subject`
  ADD PRIMARY KEY (`subject_id`);

--
-- Indexes for table `timeslot`
--
ALTER TABLE `timeslot`
  ADD PRIMARY KEY (`timeslot_id`);

--
-- Indexes for table `timetable`
--
ALTER TABLE `timetable`
  ADD PRIMARY KEY (`timetable_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `city`
--
ALTER TABLE `city`
  MODIFY `city_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `country`
--
ALTER TABLE `country`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `faculty`
--
ALTER TABLE `faculty`
  MODIFY `faculty_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `room`
--
ALTER TABLE `room`
  MODIFY `room_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `state`
--
ALTER TABLE `state`
  MODIFY `state_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `subject`
--
ALTER TABLE `subject`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `timeslot`
--
ALTER TABLE `timeslot`
  MODIFY `timeslot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `timetable`
--
ALTER TABLE `timetable`
  MODIFY `timetable_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
