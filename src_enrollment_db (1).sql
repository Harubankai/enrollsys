-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 11:34 AM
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
-- Database: `src_enrollment_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `actor` varchar(100) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `actor`, `action`, `created_at`) VALUES
(99, 'Test Student812970', 'New application: Test Student812970 (BSCS)', '2026-11-04 17:22:56'),
(100, 'Registrar', 'Application approved: Test Q Student812970 (912970)', '2026-11-04 17:23:04'),
(101, 'Test Student812970', 'Enrollment submitted: BSCS 1, 8 units, ₱8,400.00', '2026-11-04 17:23:29'),
(102, 'Test Student812970', 'Checkout started: SRC-2026-731392FA98 for ₱2,520.00', '2026-11-04 17:23:44'),
(103, 'System', 'Payment failed: SRC-2026-731392FA98', '2026-11-04 17:23:50'),
(104, 'Test Student812970', 'Checkout started: SRC-2026-0D5D2B37DF for ₱2,520.00', '2026-11-04 17:23:54'),
(105, 'System', 'Payment cancelled: SRC-2026-0D5D2B37DF', '2026-11-04 17:23:58'),
(106, 'Test Student812970', 'Checkout started: SRC-2026-50FBA5DF6C for ₱2,520.00', '2026-11-04 17:24:00'),
(107, 'PayMongo', 'Webhook rejected: invalid signature', '2026-11-04 17:24:04'),
(108, 'PayMongo', 'Webhook rejected: invalid signature', '2026-11-04 17:24:06'),
(109, 'PayMongo', 'Webhook rejected: invalid signature', '2026-11-04 17:24:09'),
(110, 'PayMongo', 'Webhook evt_live812970 rejected: live/test mode mismatch', '2026-11-04 17:24:11'),
(111, 'System', 'Payment verification failed: reference SRC-WRONG does not match SRC-2026-50FBA5DF6C', '2026-11-04 17:24:13'),
(112, 'Test Student812970', 'Payment verified (webhook): SRC-2026-50FBA5DF6C, ₱2,520.00, GCash', '2026-11-04 17:24:15'),
(113, 'Test Student812970', 'Checkout started: SRC-2026-5ACD2EDE28 for ₱5,880.00', '2026-11-04 17:24:46'),
(114, 'Test Student812970', 'Payment verified (webhook): SRC-2026-5ACD2EDE28, ₱5,880.00, Credit/Debit Card', '2026-11-04 17:24:50'),
(115, 'Test Student812970', 'Enrollment submitted: BSCS 1, 3 units, ₱4,900.00', '2026-11-04 17:24:59'),
(116, 'Test Student812970', 'Checkout started: SRC-2026-F936DCC0D3 for ₱4,900.00', '2026-11-04 17:25:01'),
(117, 'System', 'Payment SRC-2026-F936DCC0D3 needs review: expected 490000 centavos, got 100', '2026-11-04 17:25:03'),
(118, 'Registrar', 'Enrollment declined: Test Student812970', '2026-11-04 17:25:13'),
(119, 'Test Q Student812970', 'Password changed', '2026-11-04 17:25:42'),
(120, 'Test Real', 'Enrollment submitted: BSCS 2, 3 units, ₱4,900.00', '2026-11-04 17:26:09'),
(121, 'Test Real', 'Checkout started: SRC-2026-D93F42A74D for ₱4,900.00', '2026-11-04 17:26:13'),
(122, 'Test Real', 'Payment verified (api_check): SRC-2026-D93F42A74D, ₱4,900.00, Maya', '2026-11-04 17:26:18'),
(123, 'PayMongo', 'Webhook rejected: invalid signature', '2026-11-04 17:26:24'),
(124, 'PayMongo', 'Webhook rejected: invalid signature', '2026-11-04 17:26:26'),
(125, 'Administrator', 'Homepage content updated', '2026-11-06 12:22:17');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_old`
--

CREATE TABLE `enrollment_old` (
  `enrollment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `course` varchar(50) NOT NULL,
  `year_level` varchar(10) NOT NULL,
  `semester` varchar(10) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `guardian` varchar(255) DEFAULT NULL,
  `emergency_contact` varchar(20) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `payment_type` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_subjects_old`
--

CREATE TABLE `enrollment_subjects_old` (
  `subject_id` int(11) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `subject_code` varchar(50) DEFAULT NULL,
  `subject_name` varchar(255) DEFAULT NULL,
  `units` int(11) DEFAULT NULL,
  `days` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enroll_new`
--

CREATE TABLE `enroll_new` (
  `id` int(11) NOT NULL,
  `firstName` varchar(255) DEFAULT NULL,
  `middleName` varchar(255) DEFAULT NULL,
  `lastName` varchar(255) DEFAULT NULL,
  `bdate` date DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `zipcode` varchar(50) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `barangay` varchar(255) DEFAULT NULL,
  `street_address` varchar(255) DEFAULT NULL,
  `guardian` varchar(255) DEFAULT NULL,
  `relationship` varchar(255) DEFAULT NULL,
  `emergency` varchar(100) DEFAULT NULL,
  `strand` varchar(255) DEFAULT NULL,
  `schoolLast` varchar(255) DEFAULT NULL,
  `sygrad` varchar(100) DEFAULT NULL,
  `schoolAddress` varchar(255) DEFAULT NULL,
  `courseSelect` varchar(255) DEFAULT NULL,
  `photoUpload` longblob DEFAULT NULL,
  `form137` longblob DEFAULT NULL,
  `goodMoral` longblob DEFAULT NULL,
  `psa` longblob DEFAULT NULL,
  `reportCard` longblob DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','approved','declined') NOT NULL DEFAULT 'pending',
  `student_id` varchar(50) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enroll_new`
--

INSERT INTO `enroll_new` (`id`, `firstName`, `middleName`, `lastName`, `bdate`, `age`, `email`, `contact`, `zipcode`, `province`, `city`, `barangay`, `street_address`, `guardian`, `relationship`, `emergency`, `strand`, `schoolLast`, `sygrad`, `schoolAddress`, `courseSelect`, `photoUpload`, `form137`, `goodMoral`, `psa`, `reportCard`, `submitted_at`, `status`, `student_id`, `reviewed_at`) VALUES
(6, 'Test', 'Q', 'Student812970', '2006-01-15', 20, 'e2e812970@example.test', '09123456789', '2307', 'Tarlac', 'Paniqui', 'Samput', '1 Test St', 'Test Guardian', 'Mother', '09123456788', 'STEM', 'Test HS', '2024', 'Tarlac', 'BSCS', 0x89504e470d0a1a0a0000000d49484452000000010000000108060000001f15c4890000000d4944415478da636460f85f0f0002870180eb47ba920000000049454e44ae426082, 0x89504e470d0a1a0a0000000d49484452000000010000000108060000001f15c4890000000d4944415478da636460f85f0f0002870180eb47ba920000000049454e44ae426082, NULL, NULL, NULL, '2026-11-04 17:22:54', 'approved', '912970', '2026-11-05 01:23:04');

-- --------------------------------------------------------

--
-- Table structure for table `enroll_old`
--

CREATE TABLE `enroll_old` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `guardian` varchar(150) DEFAULT NULL,
  `course` varchar(50) DEFAULT NULL,
  `semester` tinyint(4) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_type` varchar(50) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT 0.00,
  `enrolled_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_id` int(11) DEFAULT NULL,
  `stud_id` varchar(50) DEFAULT NULL,
  `emergency` varchar(20) DEFAULT NULL,
  `year` tinyint(4) DEFAULT NULL,
  `academic_year` varchar(20) DEFAULT NULL,
  `selected_subjects` longtext DEFAULT NULL,
  `assessment_json` text DEFAULT NULL,
  `total_units` int(11) NOT NULL DEFAULT 0,
  `total_assessed` decimal(10,2) NOT NULL DEFAULT 0.00,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `min_payment` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending_payment','enrolled','declined','cancelled') NOT NULL DEFAULT 'pending_payment',
  `payment_status` enum('unpaid','partial','paid') NOT NULL DEFAULT 'unpaid',
  `confirmed_at` datetime DEFAULT NULL,
  `declined_reason` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enroll_old`
--

INSERT INTO `enroll_old` (`id`, `first_name`, `middle_name`, `last_name`, `email`, `address`, `guardian`, `course`, `semester`, `photo_path`, `payment_method`, `payment_type`, `amount`, `enrolled_at`, `user_id`, `stud_id`, `emergency`, `year`, `academic_year`, `selected_subjects`, `assessment_json`, `total_units`, `total_assessed`, `amount_paid`, `min_payment`, `status`, `payment_status`, `confirmed_at`, `declined_reason`) VALUES
(1, 'Test', 'Q', 'Student812970', 'e2e812970@example.test', '1 Test St', 'Test Guardian', 'BSCS', 1, 'uploads/enrollment_photos/9c209639b737199314580db3a8c34827.png', 'card', 'full', 8400.00, '2026-11-04 17:23:29', 1019, '912970', '09123456788', 1, '2026-2027', '[{\"code\":\"CS101\",\"name\":\"Introduction to Computer Science\",\"units\":3,\"days\":\"Mon\\/Wed 8:00-9:30\"},{\"code\":\"CS102\",\"name\":\"Programming 1 (Fundamentals)\",\"units\":3,\"days\":\"Tue\\/Thu 8:00-9:30\"},{\"code\":\"PE101\",\"name\":\"Physical Education 1\",\"units\":2,\"days\":\"Fri 8:00-10:00\"}]', '[{\"name\":\"Tuition Fee (per unit)\",\"amount\":4800},{\"name\":\"Library Fee\",\"amount\":1000},{\"name\":\"Athletic Fee\",\"amount\":1000},{\"name\":\"Laboratory Fee\",\"amount\":500},{\"name\":\"Miscellaneous Fees\",\"amount\":600},{\"name\":\"Application Fee\",\"amount\":500}]', 8, 8400.00, 8400.00, 2520.00, 'enrolled', 'paid', '2026-11-05 01:24:15', NULL),
(2, 'Test', 'Q', 'Student812970', 'e2e812970@example.test', '1 Test St', 'Test Guardian', 'BSCS', 2, 'uploads/enrollment_photos/b966929938c71c9ef0f6902521c46e1d.png', NULL, NULL, 4900.00, '2026-11-04 17:24:59', 1019, '912970', '09123456788', 1, '2026-2027', '[{\"code\":\"CS103\",\"name\":\"Programming 2 (OOP)\",\"units\":3,\"days\":\"Mon\\/Wed 8:00-9:30\"}]', '[{\"name\":\"Tuition Fee (per unit)\",\"amount\":1800},{\"name\":\"Library Fee\",\"amount\":1000},{\"name\":\"Athletic Fee\",\"amount\":1000},{\"name\":\"Laboratory Fee\",\"amount\":500},{\"name\":\"Miscellaneous Fees\",\"amount\":600}]', 3, 4900.00, 0.00, 1470.00, 'declined', 'unpaid', NULL, 'Test'),
(3, 'Test', '', 'Real', 'e2e812970@example.test', 'x', 'g', 'BSCS', 2, 'uploads/enrollment_photos/9234b3420de7390d6c624ebeffc24786.png', 'paymaya', 'full', 4900.00, '2026-11-04 17:26:09', 1019, '912970', '09123456788', 2, '2026-2027', '[{\"code\":\"CS203\",\"name\":\"Operating Systems\",\"units\":3,\"days\":\"Mon\\/Wed 8:00-9:30\"}]', '[{\"name\":\"Tuition Fee (per unit)\",\"amount\":1800},{\"name\":\"Library Fee\",\"amount\":1000},{\"name\":\"Athletic Fee\",\"amount\":1000},{\"name\":\"Laboratory Fee\",\"amount\":500},{\"name\":\"Miscellaneous Fees\",\"amount\":600}]', 3, 4900.00, 4900.00, 1470.00, 'declined', 'paid', '2026-11-05 01:26:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fee_items`
--

CREATE TABLE `fee_items` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `fee_type` enum('per_unit','flat') NOT NULL DEFAULT 'flat',
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `applies_to` enum('all','new') NOT NULL DEFAULT 'all',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fee_items`
--

INSERT INTO `fee_items` (`id`, `name`, `fee_type`, `amount`, `applies_to`, `is_active`, `sort_order`) VALUES
(1, 'Tuition Fee (per unit)', 'per_unit', 600.00, 'all', 1, 1),
(2, 'Library Fee', 'flat', 1000.00, 'all', 1, 2),
(3, 'Athletic Fee', 'flat', 1000.00, 'all', 1, 3),
(4, 'Laboratory Fee', 'flat', 500.00, 'all', 1, 4),
(5, 'Miscellaneous Fees', 'flat', 600.00, 'all', 1, 5),
(6, 'Application Fee', 'flat', 500.00, 'new', 1, 6);

-- --------------------------------------------------------

--
-- Table structure for table `homepage_content`
--

CREATE TABLE `homepage_content` (
  `id` int(11) NOT NULL,
  `home_h4` varchar(255) DEFAULT NULL,
  `home_h1` varchar(255) DEFAULT NULL,
  `home_p` text DEFAULT NULL,
  `home_img` varchar(255) DEFAULT NULL,
  `desc_li1` text DEFAULT NULL,
  `desc_li2` text DEFAULT NULL,
  `desc_li3` text DEFAULT NULL,
  `desc_li4` text DEFAULT NULL,
  `about_h2` varchar(255) DEFAULT NULL,
  `about_p` text DEFAULT NULL,
  `about_span` varchar(255) DEFAULT NULL,
  `about_bg_img` varchar(255) DEFAULT NULL,
  `card1_h3` varchar(255) DEFAULT NULL,
  `card1_p` text DEFAULT NULL,
  `card2_h3` varchar(255) DEFAULT NULL,
  `card2_p` text DEFAULT NULL,
  `card3_h3` varchar(255) DEFAULT NULL,
  `card3_p` text DEFAULT NULL,
  `course1_img` varchar(255) DEFAULT NULL,
  `course1_h4` varchar(255) DEFAULT NULL,
  `course1_h5` varchar(255) DEFAULT NULL,
  `course1_p` text DEFAULT NULL,
  `course2_img` varchar(255) DEFAULT NULL,
  `course2_h4` varchar(255) DEFAULT NULL,
  `course2_h5` varchar(255) DEFAULT NULL,
  `course2_p` text DEFAULT NULL,
  `course3_img` varchar(255) DEFAULT NULL,
  `course3_h4` varchar(255) DEFAULT NULL,
  `course3_h5` varchar(255) DEFAULT NULL,
  `course3_p` text DEFAULT NULL,
  `course4_img` varchar(255) DEFAULT NULL,
  `course4_h4` varchar(255) DEFAULT NULL,
  `course4_h5` varchar(255) DEFAULT NULL,
  `course4_p` text DEFAULT NULL,
  `course5_img` varchar(255) DEFAULT NULL,
  `course5_h4` varchar(255) DEFAULT NULL,
  `course5_h5` varchar(255) DEFAULT NULL,
  `course5_p` text DEFAULT NULL,
  `ads_img1` varchar(255) DEFAULT NULL,
  `ads_img2` varchar(255) DEFAULT NULL,
  `ads_img3` varchar(255) DEFAULT NULL,
  `ads_img4` varchar(255) DEFAULT NULL,
  `ads_img5` varchar(255) DEFAULT NULL,
  `ads_img6` varchar(255) DEFAULT NULL,
  `announcement_h3` varchar(255) DEFAULT NULL,
  `announcement_h4` varchar(255) DEFAULT NULL,
  `schedule_json` text DEFAULT NULL,
  `req_incoming_li1` varchar(255) DEFAULT NULL,
  `req_incoming_li2` varchar(255) DEFAULT NULL,
  `req_incoming_li3` varchar(255) DEFAULT NULL,
  `req_transferee_li1` varchar(255) DEFAULT NULL,
  `req_transferee_li2` varchar(255) DEFAULT NULL,
  `req_note_text` text DEFAULT NULL,
  `why_h2` varchar(255) DEFAULT NULL,
  `why_img` varchar(255) DEFAULT NULL,
  `contact_logo` varchar(255) DEFAULT NULL,
  `contact_h2` varchar(255) DEFAULT NULL,
  `contact_h3` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_page_text` varchar(255) DEFAULT NULL,
  `contact_page_link` varchar(255) DEFAULT NULL,
  `footer_p` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `homepage_content`
--

INSERT INTO `homepage_content` (`id`, `home_h4`, `home_h1`, `home_p`, `home_img`, `desc_li1`, `desc_li2`, `desc_li3`, `desc_li4`, `about_h2`, `about_p`, `about_span`, `about_bg_img`, `card1_h3`, `card1_p`, `card2_h3`, `card2_p`, `card3_h3`, `card3_p`, `course1_img`, `course1_h4`, `course1_h5`, `course1_p`, `course2_img`, `course2_h4`, `course2_h5`, `course2_p`, `course3_img`, `course3_h4`, `course3_h5`, `course3_p`, `course4_img`, `course4_h4`, `course4_h5`, `course4_p`, `course5_img`, `course5_h4`, `course5_h5`, `course5_p`, `ads_img1`, `ads_img2`, `ads_img3`, `ads_img4`, `ads_img5`, `ads_img6`, `announcement_h3`, `announcement_h4`, `schedule_json`, `req_incoming_li1`, `req_incoming_li2`, `req_incoming_li3`, `req_transferee_li1`, `req_transferee_li2`, `req_note_text`, `why_h2`, `why_img`, `contact_logo`, `contact_h2`, `contact_h3`, `contact_phone`, `contact_email`, `contact_page_text`, `contact_page_link`, `footer_p`, `updated_at`) VALUES
(1, '', '', 'The Online Enrollment System of St. Rose College is a web-based platform that streamlines the student registration process.', NULL, 'Accredited and recognized programs', 'Experienced faculty and mentors', 'Online access to enrollment and grades', 'Student-friendly learning environment', 'ABOUT', 'The Online Enrollment System of St. Rose College is a web-based platform designed to simplify and digitalize the student enrollment process.', 'Online Enrollment System of St. Rose College', NULL, 'Vision', 'To become a leading educational institution producing competent and values-driven graduates prepared for global challenges.', 'Mission', 'To provide quality education that nurtures academic excellence, moral integrity, and community involvement through innovation and care.', 'Core Values', 'Faith, Integrity, Excellence, and Service — guiding principles that shape our students’ character and success.', NULL, '', '', '', NULL, '', '', '', NULL, '', '', '', NULL, '', '', '', NULL, '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, 'ENROLLMENT SCHEDULE', 'REQUIREMENTS FOR ENROLLMENT', '[{\"date\":\"July 1, 2026\",\"desc\":\"1st Year - All Courses\"},{\"date\":\"July 2, 2026\",\"desc\":\"2nd Year - All Courses\"},{\"date\":\"July 3, 2026\",\"desc\":\"3rd Year - All Courses\"}]', 'Form 137 / SF10', 'Certificate of Good Moral Character', 'Form 138 / Report Card', 'Transcript of Records (TOR)', 'Certificate of Transfer Credentials', 'Please make sure all documents are original or certified true copies.', 'Why Choose Us?', NULL, NULL, 'Contact Information', 'Fill out the form and SRC will get back to you!', '123456789', 'strosecollege2002@gmail.com', 'St. Rose College Educational Foundation, Inc.', 'https://www.facebook.com/share/19jRDBrWub/?mibextid=wwXIfr', '© 2026 All Rights Reserved | BSCS 4-HEXA', '2026-11-06 12:22:16');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `attempt_key` char(64) NOT NULL,
  `attempted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `role_target` varchar(20) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `body` varchar(500) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `role_target`, `title`, `body`, `link`, `is_read`, `created_at`) VALUES
(3, 2, NULL, 'Application approved', 'Welcome! Fill out the Enrollment page to choose your subjects and pay your fees.', 'http://localhost/enrollsys/stud/enrollment.php', 0, '2026-11-04 16:55:35'),
(34, 32, NULL, 'Application approved', 'Welcome! Fill out the Enrollment page to choose your subjects and pay your fees.', 'http://localhost/enrollsys/stud/enrollment.php', 0, '2026-11-04 17:03:42'),
(59, 54, NULL, 'Application approved', 'Welcome! Fill out the Enrollment page to choose your subjects and pay your fees.', 'http://localhost/enrollsys/stud/enrollment.php', 0, '2026-11-04 17:10:10'),
(82, 75, NULL, 'Application approved', 'Welcome! Fill out the Enrollment page to choose your subjects and pay your fees.', 'http://localhost/enrollsys/stud/enrollment.php', 0, '2026-11-04 17:14:10'),
(113, NULL, 'admin', 'New student application', 'Test Student812970 applied for BSCS.', 'http://localhost/enrollsys/upadmin/view2.php?id=6', 1, '2026-11-04 17:22:56'),
(114, NULL, 'registrar', 'New student application', 'Test Student812970 applied for BSCS.', 'http://localhost/enrollsys/regis/view2.php?id=6', 1, '2026-11-04 17:22:56'),
(115, 100, NULL, 'Application approved', 'Welcome! Fill out the Enrollment page to choose your subjects and pay your fees.', 'http://localhost/enrollsys/stud/enrollment.php', 0, '2026-11-04 17:23:04'),
(116, 1019, NULL, 'Enrollment submitted', 'Your fees are assessed at ₱8,400.00. Pay online to confirm your enrollment.', 'http://localhost/enrollsys/stud/soa.php', 1, '2026-11-04 17:23:29'),
(117, NULL, 'admin', 'New enrollment submitted', 'Test Student812970, BSCS 1.', 'http://localhost/enrollsys/upadmin/view3.php?id=1', 1, '2026-11-04 17:23:29'),
(118, NULL, 'registrar', 'New enrollment submitted', 'Test Student812970, BSCS 1.', 'http://localhost/enrollsys/regis/view3.php?id=1', 1, '2026-11-04 17:23:29'),
(119, 1019, NULL, 'Payment failed', 'Your payment did not go through. No enrollment change was made. You may try again.', 'http://localhost/enrollsys/stud/soa.php', 1, '2026-11-04 17:23:50'),
(120, 1019, NULL, 'Payment cancelled', 'You left the payment page before paying. You may try again from your Statement of Account.', 'http://localhost/enrollsys/stud/soa.php', 1, '2026-11-04 17:23:58'),
(121, 1019, NULL, 'Payment successful', 'We received ₱2,520.00 through GCash. Receipt OR-2026-000003.', 'http://localhost/enrollsys/stud/receipt.php?ref=SRC-2026-50FBA5DF6C', 1, '2026-11-04 17:24:15'),
(122, NULL, 'admin', 'Payment received', 'Test Student812970 paid ₱2,520.00 (SRC-2026-50FBA5DF6C).', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:24:15'),
(123, NULL, 'registrar', 'Payment received', 'Test Student812970 paid ₱2,520.00 (SRC-2026-50FBA5DF6C).', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:24:15'),
(124, NULL, 'cashier', 'Payment received', 'Test Student812970 paid ₱2,520.00 (SRC-2026-50FBA5DF6C).', 'http://localhost/enrollsys/staff/payments.php', 0, '2026-11-04 17:24:15'),
(125, 1019, NULL, 'Enrollment confirmed', 'You are officially enrolled for A.Y. 2026-2027, semester 1.', 'http://localhost/enrollsys/stud/confirmation.php?id=1', 1, '2026-11-04 17:24:15'),
(126, 1019, NULL, 'Payment successful', 'We received ₱5,880.00 through Credit/Debit Card. Receipt OR-2026-000004.', 'http://localhost/enrollsys/stud/receipt.php?ref=SRC-2026-5ACD2EDE28', 0, '2026-11-04 17:24:50'),
(127, NULL, 'admin', 'Payment received', 'Test Student812970 paid ₱5,880.00 (SRC-2026-5ACD2EDE28).', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:24:50'),
(128, NULL, 'registrar', 'Payment received', 'Test Student812970 paid ₱5,880.00 (SRC-2026-5ACD2EDE28).', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:24:50'),
(129, NULL, 'cashier', 'Payment received', 'Test Student812970 paid ₱5,880.00 (SRC-2026-5ACD2EDE28).', 'http://localhost/enrollsys/staff/payments.php', 0, '2026-11-04 17:24:50'),
(130, 1019, NULL, 'Enrollment submitted', 'Your fees are assessed at ₱4,900.00. Pay online to confirm your enrollment.', 'http://localhost/enrollsys/stud/soa.php', 0, '2026-11-04 17:24:59'),
(131, NULL, 'admin', 'New enrollment submitted', 'Test Student812970, BSCS 1.', 'http://localhost/enrollsys/upadmin/view3.php?id=2', 1, '2026-11-04 17:24:59'),
(132, NULL, 'registrar', 'New enrollment submitted', 'Test Student812970, BSCS 1.', 'http://localhost/enrollsys/regis/view3.php?id=2', 1, '2026-11-04 17:24:59'),
(133, NULL, 'admin', 'Payment needs review', 'SRC-2026-F936DCC0D3: the amount paid does not match the checkout amount.', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:25:03'),
(134, NULL, 'cashier', 'Payment needs review', 'SRC-2026-F936DCC0D3: the amount paid does not match the checkout amount.', 'http://localhost/enrollsys/staff/payments.php', 0, '2026-11-04 17:25:03'),
(135, 1019, NULL, 'Enrollment declined', 'Test', 'http://localhost/enrollsys/stud/enrollment.php', 0, '2026-11-04 17:25:13'),
(136, 1019, NULL, 'Enrollment submitted', 'Your fees are assessed at ₱4,900.00. Pay online to confirm your enrollment.', 'http://localhost/enrollsys/stud/soa.php', 0, '2026-11-04 17:26:09'),
(137, NULL, 'admin', 'New enrollment submitted', 'Test Real, BSCS 2.', 'http://localhost/enrollsys/upadmin/view3.php?id=3', 1, '2026-11-04 17:26:09'),
(138, NULL, 'registrar', 'New enrollment submitted', 'Test Real, BSCS 2.', 'http://localhost/enrollsys/regis/view3.php?id=3', 1, '2026-11-04 17:26:09'),
(139, 1019, NULL, 'Payment successful', 'We received ₱4,900.00 through Maya. Receipt OR-2026-000006.', 'http://localhost/enrollsys/stud/receipt.php?ref=SRC-2026-D93F42A74D', 0, '2026-11-04 17:26:18'),
(140, NULL, 'admin', 'Payment received', 'Test Real paid ₱4,900.00 (SRC-2026-D93F42A74D).', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:26:18'),
(141, NULL, 'registrar', 'Payment received', 'Test Real paid ₱4,900.00 (SRC-2026-D93F42A74D).', 'http://localhost/enrollsys/staff/payments.php', 1, '2026-11-04 17:26:18'),
(142, NULL, 'cashier', 'Payment received', 'Test Real paid ₱4,900.00 (SRC-2026-D93F42A74D).', 'http://localhost/enrollsys/staff/payments.php', 0, '2026-11-04 17:26:18'),
(143, 1019, NULL, 'Enrollment confirmed', 'You are officially enrolled for A.Y. 2026-2027, semester 2.', 'http://localhost/enrollsys/stud/confirmation.php?id=3', 0, '2026-11-04 17:26:18');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `user_id`, `token_hash`, `expires_at`, `used_at`) VALUES
(5, 1019, '9ace7d4caf2e8746d7e598b6efadeed642722cfb1589b1c9a05d28dfe5c88259', '2026-11-05 02:25:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payment_transactions`
--

CREATE TABLE `payment_transactions` (
  `id` int(11) NOT NULL,
  `reference` varchar(40) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_type` enum('full','partial') NOT NULL,
  `status` enum('pending','paid','failed','cancelled','amount_mismatch') NOT NULL DEFAULT 'pending',
  `gateway_mode` enum('test','live','simulate') NOT NULL,
  `checkout_session_id` varchar(80) DEFAULT NULL,
  `payment_intent_id` varchar(80) DEFAULT NULL,
  `payment_id` varchar(80) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `checkout_url` text DEFAULT NULL,
  `verified_by` varchar(30) DEFAULT NULL,
  `receipt_no` varchar(40) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment_transactions`
--

INSERT INTO `payment_transactions` (`id`, `reference`, `enrollment_id`, `user_id`, `amount`, `payment_type`, `status`, `gateway_mode`, `checkout_session_id`, `payment_intent_id`, `payment_id`, `payment_method`, `checkout_url`, `verified_by`, `receipt_no`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 'SRC-2026-731392FA98', 1, 1019, 2520.00, 'partial', 'failed', 'simulate', 'cs_sim_b893f2c2ffae45efa2edbbbd', 'pi_sim_5095e669c13c0a1d9993a4d0', NULL, NULL, 'http://localhost/enrollsys/stud/simulated_checkout.php?ref=SRC-2026-731392FA98', NULL, NULL, NULL, '2026-11-04 17:23:44', '2026-11-04 17:23:50'),
(2, 'SRC-2026-0D5D2B37DF', 1, 1019, 2520.00, 'partial', 'cancelled', 'simulate', 'cs_sim_fbfa504871e3f9f741bfe87b', 'pi_sim_d657cd354e964ba25a8bfc5c', NULL, NULL, 'http://localhost/enrollsys/stud/simulated_checkout.php?ref=SRC-2026-0D5D2B37DF', NULL, NULL, NULL, '2026-11-04 17:23:54', '2026-11-04 17:23:58'),
(3, 'SRC-2026-50FBA5DF6C', 1, 1019, 2520.00, 'partial', 'paid', 'simulate', 'cs_sim_d4f1321c9429e86c663634fa', 'pi_sim_0bbbf3c8e91ab96e7608f0f2', 'pay_good812970', 'gcash', 'http://localhost/enrollsys/stud/simulated_checkout.php?ref=SRC-2026-50FBA5DF6C', 'webhook', 'OR-2026-000003', '2026-11-05 01:24:15', '2026-11-04 17:24:00', '2026-11-04 17:24:15'),
(4, 'SRC-2026-5ACD2EDE28', 1, 1019, 5880.00, 'full', 'paid', 'simulate', 'cs_sim_c26a3a97e6b3dda5227e7905', 'pi_sim_f10b036d31eb95070b2e4146', 'pay_sim_ac86be86428bfa7c608c', 'card', 'http://localhost/enrollsys/stud/simulated_checkout.php?ref=SRC-2026-5ACD2EDE28', 'webhook', 'OR-2026-000004', '2026-11-05 01:24:50', '2026-11-04 17:24:46', '2026-11-04 17:24:50'),
(5, 'SRC-2026-F936DCC0D3', 2, 1019, 4900.00, 'full', 'amount_mismatch', 'simulate', 'cs_sim_ce2b92e9cfcda273b52b703f', 'pi_sim_dee9645042ff83b83ff613f9', 'pay_be7b263dffb6', 'gcash', 'http://localhost/enrollsys/stud/simulated_checkout.php?ref=SRC-2026-F936DCC0D3', NULL, NULL, NULL, '2026-11-04 17:25:01', '2026-11-04 17:25:03'),
(6, 'SRC-2026-D93F42A74D', 3, 1019, 4900.00, 'full', 'paid', 'test', 'cs_d1e1e8bc4e8f4731', 'pi_cs_d1e1e8bc4e8f4731', 'pay_cs_d1e1e8bc4e8f4731', 'paymaya', 'https://checkout.paymongo.test/cs_d1e1e8bc4e8f4731', 'api_check', 'OR-2026-000006', '2026-11-05 01:26:18', '2026-11-04 17:26:13', '2026-11-04 17:26:18');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `skey` varchar(64) NOT NULL,
  `svalue` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`skey`, `svalue`) VALUES
('academic_year', '2026-2027'),
('min_downpayment_percent', '30');

-- --------------------------------------------------------

--
-- Table structure for table `student_profiles`
--

CREATE TABLE `student_profiles` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `dob` date DEFAULT NULL,
  `age` int(3) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `province` varchar(150) DEFAULT NULL,
  `city` varchar(150) DEFAULT NULL,
  `barangay` varchar(150) DEFAULT NULL,
  `zip_code` varchar(20) DEFAULT NULL,
  `street_address` varchar(255) DEFAULT NULL,
  `elementary_school` varchar(255) DEFAULT NULL,
  `elementary_year` varchar(10) DEFAULT NULL,
  `high_school` varchar(255) DEFAULT NULL,
  `high_year` varchar(10) DEFAULT NULL,
  `senior_high` varchar(255) DEFAULT NULL,
  `strand` varchar(100) DEFAULT NULL,
  `senior_year` varchar(10) DEFAULT NULL,
  `father_name` varchar(150) DEFAULT NULL,
  `father_contact` varchar(100) DEFAULT NULL,
  `father_occupation` varchar(150) DEFAULT NULL,
  `mother_name` varchar(150) DEFAULT NULL,
  `mother_contact` varchar(100) DEFAULT NULL,
  `mother_occupation` varchar(150) DEFAULT NULL,
  `guardian_name` varchar(150) DEFAULT NULL,
  `guardian_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_profiles`
--

INSERT INTO `student_profiles` (`id`, `student_id`, `first_name`, `middle_name`, `last_name`, `dob`, `age`, `gender`, `contact_number`, `email`, `province`, `city`, `barangay`, `zip_code`, `street_address`, `elementary_school`, `elementary_year`, `high_school`, `high_year`, `senior_high`, `strand`, `senior_year`, `father_name`, `father_contact`, `father_occupation`, `mother_name`, `mother_contact`, `mother_occupation`, `guardian_name`, `guardian_address`, `created_at`, `updated_at`) VALUES
(1, 123456, 'Yona', 'Bahalana', 'Ayawon', '2005-11-30', 19, 'Female', '09123232232', 'ayawonleona@gmail.com', '036900000', '036906000', 'Amacalan', '2302', 'Amacalan, Gerona, Tarlac', 'dsadsa', 'asdasd', 'sdas', 'wdwas', 'dewq', 'de', 'wewdwq', 'wdwa', '09152154247', 'dwad', 'adwaed', '09123232232', 'wadaw', 'wada', 'Amacalan, Gerona, Tarlac', '2025-11-14 19:57:39', NULL),
(2, 912970, 'Test', 'Q', 'Student812970', NULL, NULL, NULL, '09123456788', 'e2e812970@example.test', NULL, NULL, NULL, NULL, '1 Test St', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Test Guardian', NULL, '2026-11-04 17:23:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(11) NOT NULL,
  `course` varchar(20) NOT NULL,
  `year_level` tinyint(4) NOT NULL,
  `semester` tinyint(4) NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `units` tinyint(4) NOT NULL,
  `days` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `course`, `year_level`, `semester`, `code`, `name`, `units`, `days`) VALUES
(1, 'BSCS', 1, 1, 'CS101', 'Introduction to Computer Science', 3, 'Mon/Wed 8:00-9:30'),
(2, 'BSCS', 1, 1, 'CS102', 'Programming 1 (Fundamentals)', 3, 'Tue/Thu 8:00-9:30'),
(3, 'BSCS', 1, 1, 'MATH101', 'College Algebra', 3, 'Mon/Wed 9:30-11:00'),
(4, 'BSCS', 1, 1, 'ENG101', 'English Communication', 3, 'Tue/Thu 9:30-11:00'),
(5, 'BSCS', 1, 1, 'PE101', 'Physical Education 1', 2, 'Fri 8:00-10:00'),
(6, 'BSCS', 1, 1, 'NSTP101', 'NSTP 1', 3, 'Sat 9:00-12:00'),
(7, 'BSCS', 1, 2, 'CS103', 'Programming 2 (OOP)', 3, 'Mon/Wed 8:00-9:30'),
(8, 'BSCS', 1, 2, 'CS104', 'Discrete Mathematics', 3, 'Tue/Thu 8:00-9:30'),
(9, 'BSCS', 1, 2, 'CS105', 'Computer Organization', 3, 'Mon/Wed 9:30-11:00'),
(10, 'BSCS', 1, 2, 'MATH102', 'Trigonometry', 3, 'Tue/Thu 9:30-11:00'),
(11, 'BSCS', 1, 2, 'HUM101', 'Humanities', 3, 'Fri 8:00-10:00'),
(12, 'BSCS', 1, 2, 'IT101', 'Web Fundamentals', 3, 'Sat 9:00-12:00'),
(13, 'BSCS', 2, 1, 'CS201', 'Data Structures and Algorithms', 3, 'Mon/Wed 8:00-9:30'),
(14, 'BSCS', 2, 1, 'CS202', 'Computer Architecture', 3, 'Tue/Thu 8:00-9:30'),
(15, 'BSCS', 2, 1, 'STAT201', 'Probability and Statistics', 3, 'Mon/Wed 9:30-11:00'),
(16, 'BSCS', 2, 1, 'IT202', 'Database Management Systems', 3, 'Tue/Thu 9:30-11:00'),
(17, 'BSCS', 2, 1, 'PE201', 'Physical Education 2', 2, 'Fri 8:00-10:00'),
(18, 'BSCS', 2, 1, 'NSTP201', 'NSTP 2', 3, 'Sat 9:00-12:00'),
(19, 'BSCS', 2, 2, 'CS203', 'Operating Systems', 3, 'Mon/Wed 8:00-9:30'),
(20, 'BSCS', 2, 2, 'CS204', 'Object-Oriented Programming', 3, 'Tue/Thu 8:00-9:30'),
(21, 'BSCS', 2, 2, 'CS205', 'Software Engineering 1', 3, 'Mon/Wed 9:30-11:00'),
(22, 'BSCS', 2, 2, 'CS206', 'Computer Networks', 3, 'Tue/Thu 9:30-11:00'),
(23, 'BSCS', 2, 2, 'IT203', 'Web Development', 3, 'Fri 8:00-10:00'),
(24, 'BSCS', 2, 2, 'MATH203', 'Linear Algebra', 3, 'Sat 9:00-12:00'),
(25, 'BSCS', 3, 1, 'CS301', 'Artificial Intelligence', 3, 'Mon/Wed 8:00-9:30'),
(26, 'BSCS', 3, 1, 'CS302', 'Software Engineering 2', 3, 'Tue/Thu 8:00-9:30'),
(27, 'BSCS', 3, 1, 'CS303', 'Mobile Application Development', 3, 'Mon/Wed 9:30-11:00'),
(28, 'BSCS', 3, 1, 'CS304', 'Data Communications', 3, 'Tue/Thu 9:30-11:00'),
(29, 'BSCS', 3, 1, 'IT304', 'System Integration and Architecture', 3, 'Fri 8:00-10:00'),
(30, 'BSCS', 3, 1, 'RES301', 'Research Methods in Computing', 3, 'Sat 9:00-12:00'),
(31, 'BSCS', 3, 2, 'CS305', 'Information Assurance and Security', 3, 'Mon/Wed 8:00-9:30'),
(32, 'BSCS', 3, 2, 'CS306', 'Cloud Computing', 3, 'Tue/Thu 8:00-9:30'),
(33, 'BSCS', 3, 2, 'CS307', 'Human-Computer Interaction', 3, 'Mon/Wed 9:30-11:00'),
(34, 'BSCS', 3, 2, 'CS308', 'Capstone Project 1', 3, 'Tue/Thu 9:30-11:00'),
(35, 'BSCS', 3, 2, 'MGT301', 'IT Project Management', 3, 'Fri 8:00-10:00'),
(36, 'BSCS', 3, 2, 'ELEC301', 'Elective 1', 3, 'Sat 9:00-12:00'),
(37, 'BSCS', 4, 1, 'CS401', 'Capstone Project 2', 3, 'Mon/Wed 8:00-9:30'),
(38, 'BSCS', 4, 1, 'CS402', 'Emerging Technologies', 3, 'Tue/Thu 8:00-9:30'),
(39, 'BSCS', 4, 1, 'CS403', 'Advanced Database Systems', 3, 'Mon/Wed 9:30-11:00'),
(40, 'BSCS', 4, 1, 'CS404', 'Ethics in IT', 3, 'Tue/Thu 9:30-11:00'),
(41, 'BSCS', 4, 1, 'MGT402', 'Technopreneurship', 3, 'Fri 8:00-10:00'),
(42, 'BSCS', 4, 1, 'ELEC401', 'Elective 2', 3, 'Sat 9:00-12:00'),
(43, 'BSCS', 4, 2, 'CS405', 'Internship / Practicum', 6, 'Mon–Fri 8:00-5:00'),
(44, 'BSCS', 4, 2, 'CS406', 'Comprehensive Exam Review', 3, 'Sat 9:00-12:00'),
(45, 'BSBA', 1, 1, 'BUS101', 'Intro to Business', 3, 'Mon/Wed 8:00-9:30'),
(46, 'BSBA', 1, 1, 'ACC101', 'Fundamentals of Accounting', 3, 'Tue/Thu 8:00-9:30'),
(47, 'BSBA', 1, 1, 'MATH101', 'College Algebra', 3, 'Mon/Wed 9:30-11:00'),
(48, 'BSBA', 1, 1, 'ENG101', 'English Communication', 3, 'Tue/Thu 9:30-11:00'),
(49, 'BSBA', 1, 1, 'PE101', 'Physical Education 1', 2, 'Fri 8:00-10:00'),
(50, 'BSBA', 1, 1, 'NSTP101', 'NSTP 1', 3, 'Sat 9:00-12:00'),
(51, 'BSBA', 1, 2, 'MKT101', 'Principles of Marketing', 3, 'Mon/Wed 8:00-9:30'),
(52, 'BSBA', 1, 2, 'ECON101', 'Principles of Economics', 3, 'Tue/Thu 8:00-9:30'),
(53, 'BSBA', 1, 2, 'ACC102', 'Business Accounting 1', 3, 'Mon/Wed 9:30-11:00'),
(54, 'BSBA', 1, 2, 'STAT101', 'Business Statistics', 3, 'Tue/Thu 9:30-11:00'),
(55, 'BSBA', 1, 2, 'HUM101', 'Humanities', 3, 'Fri 8:00-10:00'),
(56, 'BSBA', 1, 2, 'IT101', 'Business Computing', 3, 'Sat 9:00-12:00'),
(57, 'BSA', 1, 1, 'AGR101', 'Introduction to Agriculture', 3, 'Mon/Wed 8:00-9:30'),
(58, 'BSA', 1, 1, 'AGR102', 'Crop Science', 3, 'Tue/Thu 8:00-9:30'),
(59, 'BSA', 1, 1, 'BIOL101', 'General Biology', 3, 'Mon/Wed 9:30-11:00'),
(60, 'BSA', 1, 1, 'MATH101', 'College Algebra', 3, 'Tue/Thu 9:30-11:00'),
(61, 'BSA', 1, 1, 'PE101', 'Physical Education 1', 2, 'Fri 8:00-10:00'),
(62, 'BSA', 1, 1, 'NSTP101', 'NSTP 1', 3, 'Sat 9:00-12:00'),
(63, 'BSA', 1, 2, 'AGR103', 'Soil Science', 3, 'Mon/Wed 8:00-9:30'),
(64, 'BSA', 1, 2, 'AGR104', 'Animal Husbandry', 3, 'Tue/Thu 8:00-9:30'),
(65, 'BSA', 1, 2, 'CHEM101', 'General Chemistry', 3, 'Mon/Wed 9:30-11:00'),
(66, 'BSA', 1, 2, 'AGR105', 'Agricultural Tools & Tech', 3, 'Tue/Thu 9:30-11:00'),
(67, 'BSA', 1, 2, 'HUM101', 'Humanities', 3, 'Fri 8:00-10:00'),
(68, 'BSA', 1, 2, 'AGR106', 'Farm Management', 3, 'Sat 9:00-12:00'),
(69, 'BSED', 1, 1, 'ED101', 'Foundations of Education', 3, 'Mon/Wed 8:00-9:30'),
(70, 'BSED', 1, 1, 'ENG101', 'English for Teachers', 3, 'Tue/Thu 8:00-9:30'),
(71, 'BSED', 1, 1, 'MATH101', 'Mathematics for Teachers 1', 3, 'Mon/Wed 9:30-11:00'),
(72, 'BSED', 1, 1, 'PSY101', 'Intro to Psychology', 3, 'Tue/Thu 9:30-11:00'),
(73, 'BSED', 1, 1, 'PE101', 'Physical Education 1', 2, 'Fri 8:00-10:00'),
(74, 'BSED', 1, 1, 'NSTP101', 'NSTP 1', 3, 'Sat 9:00-12:00'),
(75, 'BSED', 1, 2, 'ED102', 'Child & Adolescent Development', 3, 'Mon/Wed 8:00-9:30'),
(76, 'BSED', 1, 2, 'ED103', 'Teaching Methodology 1', 3, 'Tue/Thu 8:00-9:30'),
(77, 'BSED', 1, 2, 'ENG102', 'English Communication 2', 3, 'Mon/Wed 9:30-11:00'),
(78, 'BSED', 1, 2, 'MATH102', 'Mathematics for Teachers 2', 3, 'Tue/Thu 9:30-11:00'),
(79, 'BSED', 1, 2, 'HUM101', 'Humanities', 3, 'Fri 8:00-10:00'),
(80, 'BSED', 1, 2, 'ED104', 'Assessment & Evaluation', 3, 'Sat 9:00-12:00'),
(81, 'BEED', 1, 1, 'EDB101', 'Foundations of Early Childhood Education', 3, 'Mon/Wed 8:00-9:30'),
(82, 'BEED', 1, 1, 'EDB102', 'Health, Nutrition & Safety', 3, 'Tue/Thu 8:00-9:30'),
(83, 'BEED', 1, 1, 'ENG101', 'English for Children', 3, 'Mon/Wed 9:30-11:00'),
(84, 'BEED', 1, 1, 'MATH101', 'Mathematics for Children', 3, 'Tue/Thu 9:30-11:00'),
(85, 'BEED', 1, 1, 'PE101', 'Physical Education 1', 2, 'Fri 8:00-10:00'),
(86, 'BEED', 1, 1, 'NSTP101', 'NSTP 1', 3, 'Sat 9:00-12:00'),
(87, 'BEED', 1, 2, 'EDB103', 'Creative Arts for Young Children', 3, 'Mon/Wed 8:00-9:30'),
(88, 'BEED', 1, 2, 'EDB104', 'Child Play & Learning', 3, 'Tue/Thu 8:00-9:30'),
(89, 'BEED', 1, 2, 'EDB105', 'Literacy Development', 3, 'Mon/Wed 9:30-11:00'),
(90, 'BEED', 1, 2, 'EDB106', 'Mathematics for Young Children 2', 3, 'Tue/Thu 9:30-11:00'),
(91, 'BEED', 1, 2, 'HUM101', 'Humanities', 3, 'Fri 8:00-10:00'),
(92, 'BEED', 1, 2, 'EDB107', 'Guiding Young Children', 3, 'Sat 9:00-12:00'),
(93, 'BSCRIM', 1, 1, 'CRJ101', 'Introduction to Criminology', 3, 'Mon/Wed 8:00-9:30'),
(94, 'BSCRIM', 1, 1, 'PSY101', 'Intro to Psychology', 3, 'Tue/Thu 8:00-9:30'),
(95, 'BSCRIM', 1, 1, 'SOC101', 'Sociology', 3, 'Mon/Wed 9:30-11:00'),
(96, 'BSCRIM', 1, 1, 'LAW101', 'Criminal Law Fundamentals', 3, 'Tue/Thu 9:30-11:00'),
(97, 'BSCRIM', 1, 1, 'PE101', 'Physical Education 1', 2, 'Fri 8:00-10:00'),
(98, 'BSCRIM', 1, 1, 'NSTP101', 'NSTP 1', 3, 'Sat 9:00-12:00'),
(99, 'BSCRIM', 1, 2, 'CRJ102', 'Police Administration', 3, 'Mon/Wed 8:00-9:30'),
(100, 'BSCRIM', 1, 2, 'CRJ103', 'Criminal Investigation 1', 3, 'Tue/Thu 8:00-9:30'),
(101, 'BSCRIM', 1, 2, 'LAW102', 'Constitutional Law Basics', 3, 'Mon/Wed 9:30-11:00'),
(102, 'BSCRIM', 1, 2, 'SOC102', 'Social Problems', 3, 'Tue/Thu 9:30-11:00'),
(103, 'BSCRIM', 1, 2, 'HUM101', 'Humanities', 3, 'Fri 8:00-10:00'),
(104, 'BSCRIM', 1, 2, 'CRJ104', 'Forensics Fundamentals', 3, 'Sat 9:00-12:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `student_id` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('student','admin','registrar','cashier','teacher') DEFAULT 'student',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `student_id`, `full_name`, `email`, `password_hash`, `role`, `created_at`, `is_active`) VALUES
(1, '123456', 'Yoningz Kumakalerki', 'ayawonleona@gmail.com', '$2y$10$SgrKWceSPm7Buder81Cz7ekKNg.wg3LpKuXUbj3ybQTJJqR56j3zu', 'student', '2025-11-05 17:45:57', 1),
(2, '654321', 'Loopy Doopy', 'loopy@gmail.com', '$2y$10$rpsD0SDN83EELF7VSjtAducawoEuInR.LaNNf3pp9a2lswCsLSEui', 'student', '2025-11-05 20:44:50', 1),
(1001, 'ADMIN-001', 'Administrator', 'admin@src.edu.ph', '$2y$10$5ZypZG4z7af0gBxFqAtqteDfCCBVohCAmkGJds8TEgt2tpEzsPyf6', 'admin', '0000-00-00 00:00:00', 1),
(1002, 'REG-001', 'Registrar', 'regis@gmail.com', '$2y$10$AyNwNwtpA15tOMPcMHlqZ.0YUC3w2vVun.qmf0JbEDK/vR/b35XZW', 'registrar', '0000-00-00 00:00:00', 1),
(1003, 'CASH-001', 'Cashier', 'cashier@src.edu.ph', '$2y$10$cqRbKDgG7lfcmOwnfVe0qe0S2M4EYN3dGNK0DN7FnJ2FXsuSRYvai', 'cashier', '2026-11-04 16:48:25', 1),
(1004, 'TCH-001', 'Faculty Member', 'teacher@src.edu.ph', '$2y$10$HhR4NVd/dfBr/ACwX.dy4e6/zsZZyiVjfjT6/HGhcTT.weBzana.e', 'teacher', '2026-11-04 16:48:25', 1),
(1019, '912970', 'Test Q Student812970', 'e2e812970@example.test', '$2y$10$9Ni/OTu6vds2FoFVHxVY8uSVATGhrnpgDtyTUwJC6RVmDyOyfAbN.', 'student', '2026-11-04 17:23:04', 1),
(1020, '8812970', 'Other Test', 'other812970@example.test', '$2y$10$//y3fZ.F0.rfVu7pbx.cO.G9KM.e2wHuXomX9EIxQuh3tgbOYAFiK', 'student', '2026-11-04 17:24:29', 1);

-- --------------------------------------------------------

--
-- Table structure for table `webhook_events`
--

CREATE TABLE `webhook_events` (
  `id` int(11) NOT NULL,
  `event_id` varchar(80) NOT NULL,
  `event_type` varchar(80) NOT NULL,
  `livemode` tinyint(1) NOT NULL DEFAULT 0,
  `outcome` varchar(255) DEFAULT NULL,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `webhook_events`
--

INSERT INTO `webhook_events` (`id`, `event_id`, `event_type`, `livemode`, `outcome`, `received_at`) VALUES
(30, 'evt_sim_103a006a832b987f4493', 'payment.failed', 0, 'marked failed', '2026-11-04 17:23:50'),
(31, 'evt_ref812970', 'checkout_session.payment.paid', 0, 'rejected: reference mismatch', '2026-11-04 17:24:13'),
(32, 'evt_b812970', 'checkout_session.payment.paid', 0, 'applied', '2026-11-04 17:24:15'),
(33, 'evt_c812970', 'checkout_session.payment.paid', 0, 'already applied', '2026-11-04 17:24:19'),
(34, 'evt_sim_3c77f7da7c02e0c51679', 'checkout_session.payment.paid', 0, 'applied', '2026-11-04 17:24:50'),
(35, 'evt_m812970', 'checkout_session.payment.paid', 0, 'rejected: amount mismatch', '2026-11-04 17:25:03'),
(36, 'evt_real1793813182', 'checkout_session.payment.paid', 0, 'ignored: unknown checkout session', '2026-11-04 17:26:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enrollment_old`
--
ALTER TABLE `enrollment_old`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD KEY `fk_enroll_student` (`student_id`);

--
-- Indexes for table `enrollment_subjects_old`
--
ALTER TABLE `enrollment_subjects_old`
  ADD PRIMARY KEY (`subject_id`),
  ADD KEY `fk_subject_enrollment` (`enrollment_id`);

--
-- Indexes for table `enroll_new`
--
ALTER TABLE `enroll_new`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enroll_old`
--
ALTER TABLE `enroll_old`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fee_items`
--
ALTER TABLE `fee_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_fee_name` (`name`);

--
-- Indexes for table `homepage_content`
--
ALTER TABLE `homepage_content`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_attempt` (`attempt_key`,`attempted_at`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notif_user` (`user_id`),
  ADD KEY `idx_notif_role` (`role_target`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`);

--
-- Indexes for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD UNIQUE KEY `checkout_session_id` (`checkout_session_id`),
  ADD UNIQUE KEY `payment_id` (`payment_id`),
  ADD UNIQUE KEY `receipt_no` (`receipt_no`),
  ADD KEY `idx_txn_enrollment` (`enrollment_id`),
  ADD KEY `idx_txn_intent` (`payment_intent_id`),
  ADD KEY `idx_txn_status` (`status`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`skey`);

--
-- Indexes for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_subject` (`course`,`year_level`,`semester`,`code`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_student_id` (`student_id`),
  ADD UNIQUE KEY `uq_users_email` (`email`);

--
-- Indexes for table `webhook_events`
--
ALTER TABLE `webhook_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_id` (`event_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT for table `enrollment_old`
--
ALTER TABLE `enrollment_old`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_subjects_old`
--
ALTER TABLE `enrollment_subjects_old`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enroll_new`
--
ALTER TABLE `enroll_new`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `enroll_old`
--
ALTER TABLE `enroll_old`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fee_items`
--
ALTER TABLE `fee_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `homepage_content`
--
ALTER TABLE `homepage_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=144;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payment_transactions`
--
ALTER TABLE `payment_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `student_profiles`
--
ALTER TABLE `student_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=313;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1021;

--
-- AUTO_INCREMENT for table `webhook_events`
--
ALTER TABLE `webhook_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `enrollment_old`
--
ALTER TABLE `enrollment_old`
  ADD CONSTRAINT `fk_enroll_student` FOREIGN KEY (`student_id`) REFERENCES `student_profiles` (`student_id`) ON DELETE CASCADE;

--
-- Constraints for table `enrollment_subjects_old`
--
ALTER TABLE `enrollment_subjects_old`
  ADD CONSTRAINT `fk_subject_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollment_old` (`enrollment_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
