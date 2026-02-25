-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 19, 2025 at 08:33 PM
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
-- Database: `reviews`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(2000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `name`, `description`) VALUES
(1, 'Healthcare', 'Services related to medical care, wellness, and health support.'),
(2, 'Education', 'Services involving teaching, learning, and knowledge development.'),
(3, 'Finance', 'Services related to banking, investing, and financial management.'),
(4, 'Technology', 'Services involving software, hardware, IT, and digital solutions.'),
(5, 'Hospitality', 'Services centered around accommodation, food, and customer experiences.');

-- --------------------------------------------------------

--
-- Table structure for table `service`
--

CREATE TABLE `service` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(2000) NOT NULL,
  `category_id` int(11) NOT NULL,
  `street_address_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service`
--

INSERT INTO `service` (`id`, `name`, `description`, `category_id`, `street_address_id`) VALUES
(1, 'VistaView Lodge', 'Comprehensive service for Hospitality needs.', 5, 1),
(2, 'CircuitLab', 'Affordable and reliable Technology services.', 4, 2),
(3, 'Everlife Health', 'Tailored solutions for Healthcare challenges.', 1, 3),
(4, 'Summit Learning', 'Comprehensive service for Education needs.', 2, 4),
(5, 'Nova Finance Group', 'Leading the way in Finance innovation.', 3, 5),
(6, 'Urban Retreat Hotel', 'Trusted provider in the field of Hospitality.', 5, 6),
(7, 'QuantumCore', 'Expertise in handling all aspects of Technology.', 4, 7),
(8, 'PulsePoint Medical', 'Comprehensive service for Healthcare needs.', 1, 8),
(9, 'ExcelPrep Institute', 'Tailored solutions for Education challenges.', 2, 9),
(10, 'SafeHarbor Finance', 'Customer-focused approach to Finance service.', 3, 10),
(11, 'Serene Shores Inn', 'Efficient and effective Hospitality offerings.', 5, 11),
(12, 'FusionSoft', 'Trusted provider in the field of Technology.', 4, 12),
(13, 'Wellness First Clinic', 'Your go-to option for professional Healthcare support.', 1, 13),
(14, 'Insight Tutoring', 'Affordable and reliable Education services.', 2, 14),
(15, 'CapitalWise', 'Leading the way in Finance innovation.', 3, 15),
(16, 'The Savory Spoon', 'Efficient and effective Hospitality offerings.', 5, 16),
(17, 'CyberNova', 'Advanced techniques used in Technology services.', 4, 17),
(18, 'Green Valley Wellness', 'Comprehensive service for Healthcare needs.', 1, 18),
(19, 'NextGen Learning', 'Tailored solutions for Education challenges.', 2, 19),
(20, 'BrightFuture Banking', 'Expertise in handling all aspects of Finance.', 3, 20),
(21, 'Tranquil Stays', 'Customer-focused approach to Hospitality service.', 5, 21),
(22, 'ByteBloom', 'Affordable and reliable Technology services.', 4, 22),
(23, 'ThriveCare', 'Trusted provider in the field of Healthcare.', 1, 23),
(24, 'Aspire Learning Center', 'Efficient and effective Education offerings.', 2, 24),
(25, 'MoneyMap Advisors', 'Leading the way in Finance innovation.', 3, 25),
(26, 'Golden Plate Bistro', 'Tailored solutions for Hospitality challenges.', 5, 26),
(27, 'TechBridge Systems', 'Comprehensive service for Technology needs.', 4, 27),
(28, 'MediTrust Clinic', 'Affordable and reliable Healthcare services.', 1, 28),
(29, 'Scholars\' Hub', 'Trusted provider in the field of Education.', 2, 29),
(30, 'GoldStar Financial', 'Customer-focused approach to Finance service.', 3, 30),
(31, 'Harvest Table', 'Comprehensive service for Hospitality needs.', 5, 31),
(32, 'DigitalNest Solutions', 'Tailored solutions for Technology challenges.', 4, 32),
(33, 'Harmony Medical', 'Affordable and reliable Healthcare services.', 1, 33),
(34, 'Pathway Scholars', 'Efficient and effective Education offerings.', 2, 34),
(35, 'BrightFuture Banking', 'Leading the way in Finance innovation.', 3, 35),
(36, 'Blue Haven Resort', 'Trusted provider in the field of Hospitality.', 5, 36),
(37, 'InnoWare Technologies', 'Expertise in handling all aspects of Technology.', 4, 37),
(38, 'Sunrise Family Health', 'Comprehensive service for Healthcare needs.', 1, 38),
(39, 'Global Education Services', 'Tailored solutions for Education challenges.', 2, 39),
(40, 'SecurePath Investments', 'Affordable and reliable Finance services.', 3, 40),
(41, 'Cozy Corner Café', 'Efficient and effective Hospitality offerings.', 5, 41),
(42, 'NextEra Tech', 'Trusted provider in the field of Technology.', 4, 42),
(43, 'Heartland Health', 'Customer-focused approach to Healthcare service.', 1, 43),
(44, 'Knowledge Tree', 'Leading the way in Education innovation.', 2, 44),
(45, 'TrustedFunds', 'Expertise in handling all aspects of Finance.', 3, 45),
(46, 'Sunset Palms', 'Trusted provider in the field of Hospitality.', 5, 46),
(47, 'CodeCrafters', 'Comprehensive service for Technology needs.', 4, 47),
(48, 'VitalCare Center', 'Affordable and reliable Healthcare services.', 1, 48),
(49, 'Bright Minds Academy', 'Efficient and effective Education offerings.', 2, 49),
(50, 'Evergreen Capital', 'Tailored solutions for Finance challenges.', 3, 50),
(51, 'Blue Haven Resort', 'Affordable and reliable Hospitality services.', 5, 51),
(52, 'QuantumCore', 'Tailored solutions for Technology challenges.', 4, 52),
(53, 'PulsePoint Medical', 'Efficient and effective Healthcare offerings.', 1, 53),
(54, 'Summit Learning', 'Leading the way in Education innovation.', 2, 54),
(55, 'Nova Finance Group', 'Expertise in handling all aspects of Finance.', 3, 55),
(56, 'Urban Retreat Hotel', 'Tailored solutions for Hospitality challenges.', 5, 56),
(57, 'FusionSoft', 'Advanced techniques used in Technology services.', 4, 57),
(58, 'Wellness First Clinic', 'Trusted provider in the field of Healthcare.', 1, 58),
(59, 'Insight Tutoring', 'Comprehensive service for Education needs.', 2, 59),
(60, 'CapitalWise', 'Efficient and effective Finance offerings.', 3, 60),
(61, 'The Savory Spoon', 'Customer-focused approach to Hospitality service.', 5, 61),
(62, 'CyberNova', 'Expertise in handling all aspects of Technology.', 4, 62),
(63, 'Green Valley Wellness', 'Affordable and reliable Healthcare services.', 1, 63),
(64, 'NextGen Learning', 'Tailored solutions for Education challenges.', 2, 64),
(65, 'BrightFuture Banking', 'Trusted provider in the field of Finance.', 3, 65),
(66, 'Tranquil Stays', 'Efficient and effective Hospitality offerings.', 5, 66),
(67, 'ByteBloom', 'Comprehensive service for Technology needs.', 4, 67),
(68, 'ThriveCare', 'Tailored solutions for Healthcare challenges.', 1, 68),
(69, 'Aspire Learning Center', 'Trusted provider in the field of Education.', 2, 69),
(70, 'MoneyMap Advisors', 'Affordable and reliable Finance services.', 3, 70),
(71, 'Golden Plate Bistro', 'Trusted provider in the field of Hospitality.', 5, 71),
(72, 'TechBridge Systems', 'Efficient and effective Technology offerings.', 4, 72),
(73, 'MediTrust Clinic', 'Comprehensive service for Healthcare needs.', 1, 73),
(74, 'Scholars\' Hub', 'Tailored solutions for Education challenges.', 2, 74),
(75, 'GoldStar Financial', 'Expertise in handling all aspects of Finance.', 3, 75),
(76, 'Harvest Table', 'Leading the way in Hospitality innovation.', 5, 76),
(77, 'DigitalNest Solutions', 'Trusted provider in the field of Technology.', 4, 77),
(78, 'Harmony Medical', 'Affordable and reliable Healthcare services.', 1, 78),
(79, 'Pathway Scholars', 'Customer-focused approach to Education service.', 2, 79),
(80, 'BrightFuture Banking', 'Efficient and effective Finance offerings.', 3, 80),
(81, 'Blue Haven Resort', 'Comprehensive service for Hospitality needs.', 5, 81),
(82, 'InnoWare Technologies', 'Tailored solutions for Technology challenges.', 4, 82),
(83, 'Sunrise Family Health', 'Trusted provider in the field of Healthcare.', 1, 83),
(84, 'Global Education Services', 'Affordable and reliable Education services.', 2, 84),
(85, 'SecurePath Investments', 'Leading the way in Finance innovation.', 3, 85),
(86, 'Cozy Corner Café', 'Efficient and effective Hospitality offerings.', 5, 86),
(87, 'NextEra Tech', 'Trusted provider in the field of Technology.', 4, 87),
(88, 'Heartland Health', 'Tailored solutions for Healthcare challenges.', 1, 88),
(89, 'Knowledge Tree', 'Customer-focused approach to Education service.', 2, 89),
(90, 'TrustedFunds', 'Comprehensive service for Finance needs.', 3, 90),
(91, 'Sunset Palms', 'Tailored solutions for Hospitality challenges.', 5, 91),
(92, 'CodeCrafters', 'Advanced techniques used in Technology services.', 4, 92),
(93, 'VitalCare Center', 'Efficient and effective Healthcare offerings.', 1, 93),
(94, 'Bright Minds Academy', 'Affordable and reliable Education services.', 2, 94),
(95, 'Evergreen Capital', 'Trusted provider in the field of Finance.', 3, 95),
(96, 'Serene Shores Inn', 'Comprehensive service for Hospitality needs.', 5, 96),
(97, 'QuantumCore', 'Tailored solutions for Technology challenges.', 4, 97),
(98, 'Everlife Health', 'Customer-focused approach to Healthcare service.', 1, 98),
(99, 'Summit Learning', 'Efficient and effective Education offerings.', 2, 99),
(100, 'Nova Finance Group', 'Leading the way in Finance innovation.', 3, 100);

-- --------------------------------------------------------

--
-- Table structure for table `service_review`
--

CREATE TABLE `service_review` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `review` varchar(4000) NOT NULL,
  `rating` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_review`
--

INSERT INTO `service_review` (`id`, `user_id`, `service_id`, `review`, `rating`) VALUES
(1, 1, 1, 'A comfortable and clean environment. Loved it!', 4),
(2, 2, 2, 'Reliable and efficient service. Impressive tech!', 4),
(3, 3, 3, 'Great healthcare service. Felt very supported.', 5),
(4, 4, 4, 'Fantastic learning experience. Improved a lot!', 4),
(5, 5, 5, 'Very professional and insightful team.', 5),
(6, 6, 6, 'Everything was perfect, highly recommend this place.', 4),
(7, 7, 7, 'Affordable and professional technology services.', 5),
(8, 8, 8, 'Outstanding clinic with caring staff.', 5),
(9, 9, 9, 'Fantastic learning experience. Improved a lot!', 5),
(10, 10, 10, 'Smart financial advice and helpful service.', 4),
(11, 11, 11, 'Excellent customer service at the hotel.', 5),
(12, 12, 12, 'Affordable and professional technology services.', 5),
(13, 13, 13, 'Great healthcare service. Felt very supported.', 5),
(14, 14, 14, 'Tailored tutoring that really helped me.', 4),
(15, 15, 15, 'Efficient and easy to work with. Great experience.', 5),
(16, 16, 16, 'Great stay! Friendly staff and cozy atmosphere.', 5),
(17, 17, 17, 'Top-notch tech support. Fixed everything quickly.', 4),
(18, 18, 18, 'Great healthcare service. Felt very supported.', 4),
(19, 19, 19, 'Fantastic learning experience. Improved a lot!', 4),
(20, 20, 20, 'Smart financial advice and helpful service.', 4),
(21, 21, 21, 'Wonderful hospitality, very welcoming.', 4),
(22, 22, 22, 'Reliable and efficient service. Impressive tech!', 5),
(23, 23, 23, 'Clean facilities and professional doctors.', 4),
(24, 24, 24, 'Fantastic learning experience. Improved a lot!', 5),
(25, 25, 25, 'Very professional and insightful team.', 5),
(26, 26, 26, 'Excellent customer service at the hotel.', 4),
(27, 27, 27, 'Top-notch tech support. Fixed everything quickly.', 5),
(28, 28, 28, 'Outstanding clinic with caring staff.', 4),
(29, 29, 29, 'Very supportive and skilled instructors.', 4),
(30, 30, 30, 'Financial services exceeded expectations!', 5),
(31, 31, 31, 'A comfortable and clean environment. Loved it!', 4),
(32, 32, 32, 'Highly skilled team. Solved my problems fast.', 5),
(33, 33, 33, 'Felt very comfortable and well cared for.', 4),
(34, 34, 34, 'Enjoyed the educational approach here.', 5),
(35, 35, 35, 'Very professional and insightful team.', 5),
(36, 36, 36, 'Great stay! Friendly staff and cozy atmosphere.', 4),
(37, 37, 37, 'Highly skilled team. Solved my problems fast.', 5),
(38, 38, 38, 'Great healthcare service. Felt very supported.', 4),
(39, 39, 39, 'Fantastic learning experience. Improved a lot!', 4),
(40, 40, 40, 'Helped me organize my finances perfectly.', 5),
(41, 41, 41, 'Great stay! Friendly staff and cozy atmosphere.', 4),
(42, 42, 42, 'Reliable and efficient service. Impressive tech!', 5),
(43, 43, 43, 'Felt very comfortable and well cared for.', 5),
(44, 44, 44, 'Enjoyed the educational approach here.', 4),
(45, 45, 45, 'Smart financial advice and helpful service.', 4),
(46, 46, 46, 'A comfortable and clean environment. Loved it!', 4),
(47, 47, 47, 'Highly skilled team. Solved my problems fast.', 4),
(48, 48, 48, 'Felt very comfortable and well cared for.', 5),
(49, 49, 49, 'Great place to learn and grow academically.', 5),
(50, 50, 50, 'Efficient and easy to work with. Great experience.', 4),
(51, 51, 51, 'Excellent customer service at the hotel.', 5),
(52, 52, 52, 'Affordable and professional technology services.', 4),
(53, 53, 53, 'Clean facilities and professional doctors.', 4),
(54, 54, 54, 'Fantastic learning experience. Improved a lot!', 4),
(55, 55, 55, 'Financial services exceeded expectations!', 5),
(56, 56, 56, 'Wonderful hospitality, very welcoming.', 4),
(57, 57, 57, 'Affordable and professional technology services.', 5),
(58, 58, 58, 'Excellent medical care, very attentive staff.', 4),
(59, 59, 59, 'Tailored tutoring that really helped me.', 5),
(60, 60, 60, 'Smart financial advice and helpful service.', 5),
(61, 61, 61, 'Everything was perfect, highly recommend this place.', 4),
(62, 62, 62, 'Great experience with their technology solutions.', 4),
(63, 63, 63, 'Felt very comfortable and well cared for.', 5),
(64, 64, 64, 'Great place to learn and grow academically.', 5),
(65, 65, 65, 'Efficient and easy to work with. Great experience.', 5),
(66, 66, 66, 'Wonderful hospitality, very welcoming.', 4),
(67, 67, 67, 'Great experience with their technology solutions.', 4),
(68, 68, 68, 'Great healthcare service. Felt very supported.', 5),
(69, 69, 69, 'Tailored tutoring that really helped me.', 5),
(70, 70, 70, 'Helped me organize my finances perfectly.', 5),
(71, 71, 71, 'A comfortable and clean environment. Loved it!', 4),
(72, 72, 72, 'Top-notch tech support. Fixed everything quickly.', 5),
(73, 73, 73, 'Clean facilities and professional doctors.', 5),
(74, 74, 74, 'Tailored tutoring that really helped me.', 4),
(75, 75, 75, 'Smart financial advice and helpful service.', 5),
(76, 76, 76, 'Great stay! Friendly staff and cozy atmosphere.', 5),
(77, 77, 77, 'Top-notch tech support. Fixed everything quickly.', 5),
(78, 78, 78, 'Excellent medical care, very attentive staff.', 4),
(79, 79, 79, 'Enjoyed the educational approach here.', 4),
(80, 80, 80, 'Helped me organize my finances perfectly.', 5),
(81, 81, 81, 'A comfortable and clean environment. Loved it!', 5),
(82, 82, 82, 'Affordable and professional technology services.', 4),
(83, 83, 83, 'Felt very comfortable and well cared for.', 5),
(84, 84, 84, 'Very supportive and skilled instructors.', 4),
(85, 85, 85, 'Financial services exceeded expectations!', 5),
(86, 86, 86, 'A comfortable and clean environment. Loved it!', 5),
(87, 87, 87, 'Great experience with their technology solutions.', 5),
(88, 88, 88, 'Excellent medical care, very attentive staff.', 5),
(89, 89, 89, 'Tailored tutoring that really helped me.', 4),
(90, 90, 90, 'Very professional and insightful team.', 4),
(91, 91, 91, 'Excellent customer service at the hotel.', 4),
(92, 92, 92, 'Top-notch tech support. Fixed everything quickly.', 4),
(93, 93, 93, 'Excellent medical care, very attentive staff.', 5),
(94, 94, 94, 'Fantastic learning experience. Improved a lot!', 4),
(95, 95, 95, 'Very professional and insightful team.', 5),
(96, 96, 96, 'A comfortable and clean environment. Loved it!', 5),
(97, 97, 97, 'Highly skilled team. Solved my problems fast.', 5),
(98, 98, 98, 'Clean facilities and professional doctors.', 4),
(99, 99, 99, 'Fantastic learning experience. Improved a lot!', 5),
(100, 100, 100, 'Very professional and insightful team.', 5);

-- --------------------------------------------------------

--
-- Table structure for table `street_address`
--

CREATE TABLE `street_address` (
  `id` int(11) NOT NULL,
  `street_number` int(11) NOT NULL,
  `street_name` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `postal_code` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `street_address`
--

INSERT INTO `street_address` (`id`, `street_number`, `street_name`, `city`, `state`, `postal_code`) VALUES
(1, 9077, 'Fir Ln', 'Newark', 'NJ', 39949),
(2, 2162, 'Cypress Blvd', 'Columbus', 'MN', 21837),
(3, 4390, 'Poplar Ct', 'Newark', 'FL', 89864),
(4, 6047, 'Oak Cir', 'Salt Lake City', 'MA', 23586),
(5, 8217, 'Main Blvd', 'Miami', 'GA', 62883),
(6, 7792, 'Maple Blvd', 'Raleigh', 'NC', 72343),
(7, 711, 'Laurel Ct', 'Chicago', 'NC', 32619),
(8, 7618, 'Laurel St', 'Charlotte', 'CA', 92580),
(9, 1800, 'Poplar Blvd', 'Raleigh', 'MN', 81676),
(10, 3255, 'Redwood Cir', 'San Diego', 'IL', 50533),
(11, 6326, 'Magnolia Cir', 'Indianapolis', 'MN', 18746),
(12, 4431, 'Sycamore Ave', 'Indianapolis', 'CA', 19174),
(13, 8533, 'Birch Ave', 'Seattle', 'AZ', 40772),
(14, 4097, 'Oak Ln', 'Austin', 'WA', 28424),
(15, 1965, 'Main Ave', 'Columbus', 'OH', 68687),
(16, 3037, 'Dogwood Way', 'Phoenix', 'AZ', 94029),
(17, 9743, 'Oak Dr', 'Raleigh', 'MD', 91894),
(18, 9298, 'Spruce Blvd', 'Charlotte', 'CO', 66653),
(19, 6957, 'Chestnut Pl', 'Austin', 'TX', 66732),
(20, 5400, 'Juniper Blvd', 'Columbus', 'FL', 70427),
(21, 2312, 'Ash Ave', 'Seattle', 'MN', 96200),
(22, 2977, 'Laurel Blvd', 'Baltimore', 'IL', 77809),
(23, 3552, 'Willow Ave', 'Atlanta', 'MD', 95526),
(24, 7570, 'Sycamore Ave', 'Raleigh', 'NJ', 69672),
(25, 4718, 'Chestnut Blvd', 'Phoenix', 'OR', 20454),
(26, 1701, 'Magnolia Cir', 'Phoenix', 'NJ', 69875),
(27, 8375, 'Willow Ln', 'Salt Lake City', 'CA', 28869),
(28, 9528, 'Maple Way', 'Springfield', 'CA', 90476),
(29, 9713, 'Willow Ln', 'Las Vegas', 'NC', 38448),
(30, 8632, 'Cypress St', 'Columbus', 'UT', 76495),
(31, 8271, 'Ash Cir', 'San Diego', 'CO', 15144),
(32, 4124, 'Elm Ln', 'Austin', 'CA', 85484),
(33, 9281, 'Poplar Way', 'Salt Lake City', 'CA', 25015),
(34, 9189, 'Main Ct', 'Salt Lake City', 'MA', 49099),
(35, 1510, 'Birch Ct', 'Charlotte', 'OH', 93576),
(36, 7592, 'Laurel St', 'San Diego', 'WA', 72537),
(37, 4333, 'Dogwood Pl', 'Columbus', 'NC', 43229),
(38, 4041, 'Spruce Dr', 'San Diego', 'FL', 83696),
(39, 5419, 'Cypress Cir', 'Raleigh', 'FL', 83611),
(40, 3294, 'Magnolia Ave', 'Portland', 'MA', 97203),
(41, 1851, 'Hickory Ct', 'San Diego', 'IN', 53048),
(42, 9187, 'Pine Rd', 'San Diego', 'MD', 42077),
(43, 2192, 'Fir Cir', 'Raleigh', 'FL', 31694),
(44, 7879, 'Fir Ln', 'Las Vegas', 'MD', 63558),
(45, 5366, 'Elm Rd', 'Miami', 'IL', 97313),
(46, 9934, 'Sycamore Way', 'Las Vegas', 'CA', 11958),
(47, 912, 'Fir Cir', 'Portland', 'CO', 49574),
(48, 4694, 'Fir Cir', 'Miami', 'WA', 31944),
(49, 5752, 'Birch Ave', 'Indianapolis', 'IN', 26346),
(50, 6321, 'Sycamore Rd', 'Atlanta', 'MN', 79634),
(51, 2431, 'Oak Cir', 'Chicago', 'NJ', 53249),
(52, 9585, 'Redwood St', 'Newark', 'MA', 39786),
(53, 8796, 'Hickory Ave', 'Baltimore', 'GA', 25674),
(54, 1382, 'Laurel Blvd', 'Seattle', 'MN', 74119),
(55, 6380, 'Chestnut Ave', 'Boston', 'OR', 70388),
(56, 1465, 'Willow Ave', 'Chicago', 'MA', 18894),
(57, 1285, 'Sycamore Blvd', 'Salt Lake City', 'MN', 86965),
(58, 7593, 'Sycamore Dr', 'Portland', 'NJ', 57776),
(59, 9438, 'Cedar Way', 'Seattle', 'NC', 74224),
(60, 9680, 'Laurel Blvd', 'Baltimore', 'IN', 23622),
(61, 8698, 'Maple Ln', 'Las Vegas', 'MA', 61033),
(62, 6664, 'Sycamore St', 'Raleigh', 'NV', 26684),
(63, 8163, 'Cedar Ave', 'San Jose', 'OH', 64773),
(64, 201, 'Main Dr', 'Boston', 'TX', 63356),
(65, 7239, 'Maple Blvd', 'Denver', 'IL', 84361),
(66, 4832, 'Sycamore Ln', 'Miami', 'MD', 18257),
(67, 2492, 'Maple St', 'Portland', 'IL', 22745),
(68, 5930, 'Maple Way', 'San Diego', 'MD', 50260),
(69, 5789, 'Dogwood Ave', 'San Diego', 'GA', 58722),
(70, 9135, 'Main Pl', 'Springfield', 'TX', 30818),
(71, 7980, 'Redwood Way', 'Newark', 'TX', 82661),
(72, 726, 'Chestnut Pl', 'Raleigh', 'GA', 63866),
(73, 734, 'Birch Ave', 'Miami', 'NJ', 90511),
(74, 3643, 'Oak Dr', 'Charlotte', 'MA', 11569),
(75, 8038, 'Spruce St', 'Baltimore', 'FL', 13880),
(76, 5835, 'Elm Pl', 'Atlanta', 'NJ', 39782),
(77, 5564, 'Pine Cir', 'Seattle', 'NC', 81675),
(78, 4612, 'Main Dr', 'Phoenix', 'IL', 74454),
(79, 9049, 'Ash Rd', 'Raleigh', 'TX', 52551),
(80, 940, 'Chestnut Blvd', 'San Jose', 'TX', 94777),
(81, 5456, 'Pine Ave', 'Portland', 'MA', 97097),
(82, 5688, 'Cedar Ln', 'Indianapolis', 'IL', 99132),
(83, 553, 'Juniper Pl', 'Indianapolis', 'MD', 28720),
(84, 1774, 'Dogwood Rd', 'Portland', 'IL', 32843),
(85, 8625, 'Hickory Ln', 'Raleigh', 'GA', 80973),
(86, 8205, 'Willow Ave', 'Salt Lake City', 'CA', 33288),
(87, 3187, 'Dogwood Dr', 'Miami', 'AZ', 69215),
(88, 6121, 'Willow Rd', 'Las Vegas', 'CO', 17655),
(89, 4185, 'Willow Cir', 'San Diego', 'AZ', 72171),
(90, 7588, 'Cypress Dr', 'Raleigh', 'WA', 65831),
(91, 4131, 'Main Cir', 'Charlotte', 'NV', 31269),
(92, 6827, 'Pine Ave', 'Portland', 'GA', 67543),
(93, 5487, 'Sycamore Pl', 'Charlotte', 'MA', 93606),
(94, 1010, 'Juniper Pl', 'Miami', 'TX', 24439),
(95, 5908, 'Chestnut St', 'Baltimore', 'MN', 30836),
(96, 9121, 'Poplar Pl', 'Phoenix', 'NC', 58717),
(97, 6177, 'Laurel Dr', 'Columbus', 'NV', 33293),
(98, 3594, 'Birch Pl', 'Newark', 'MN', 78369),
(99, 8986, 'Birch Dr', 'Phoenix', 'CA', 72933),
(100, 9185, 'Poplar Pl', 'Boston', 'OR', 32823);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `authKey` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `name`, `username`, `authKey`) VALUES
(1, 'testemail@gmail.com', 'password123', 'John Doe', 'user001', '0331f7c1'),
(2, 'brookschristina@yahoo.com', 'HT)4RlvJEE', 'Scott Campbell', 'user002', '2e9c6d9c'),
(3, 'fitzgeraldsarah@yahoo.com', '@x#K5Yy+uv', 'Rhonda Baxter MD', 'user003', 'b63b7f78'),
(4, 'kempjustin@yahoo.com', '&)pz5Yz*7v', 'William Gordon', 'user004', 'a1b7d08b'),
(5, 'marcus33@yahoo.com', 'E&Bfp8CvRl', 'Daniel Mcclure', 'user005', '9a12684c'),
(6, 'amber46@hotmail.com', 'M8VGx#(o*S', 'Todd Rodriguez', 'user006', '60e10566'),
(7, 'zevans@outlook.com', 'Vt6ga3EiU+', 'Angela Espinoza', 'user007', 'a81c6efc'),
(8, 'davidhudson@yahoo.com', '!jFq5aAp1T', 'Linda Page', 'user008', 'cee5138b'),
(9, 'isaac93@outlook.com', '^5CS$yi97k', 'Rita Watkins', 'user009', 'd580cfd6'),
(10, 'carlalin@outlook.com', 'XLy@0Ws!3O', 'Maria Christensen', 'user010', '5d6dea6e'),
(11, 'mmorrison@yahoo.com', '@MBozdN!3@', 'Kristin Lynn', 'user011', '238d68f0'),
(12, 'elizabethgreen@hotmail.com', '@0IOi6r(cu', 'Jeanne Jones', 'user012', '87a8fe17'),
(13, 'baxterregina@hotmail.com', '_3Ir($Ibv@', 'Mr. Andrew Kane', 'user013', 'c10282a0'),
(14, 'gjenkins@gmail.com', 'N2Io+wc+(O', 'Taylor Humphrey', 'user014', 'a50fdf7b'),
(15, 'michael75@yahoo.com', 'e)3$UXoNBA', 'Zachary Doyle', 'user015', '290c363a'),
(16, 'juan49@gmail.com', '$&2R&luelg', 'Steven Valenzuela', 'user016', 'ccfdc74e'),
(17, 'juliepierce@yahoo.com', '7h4_ByPPf%', 'Denise Barrett', 'user017', '7a6a6f08'),
(18, 'donjohnston@gmail.com', 'r5HnXfTZ%S', 'Mark Luna', 'user018', 'fa359d16'),
(19, 'tonya52@yahoo.com', 'tg$S&rZo*4', 'Toni Lloyd', 'user019', 'a76b1e4c'),
(20, 'graymarissa@outlook.com', '@vN!L)F(9Q', 'Ryan Bailey', 'user020', '8f386be8'),
(21, 'kjordan@hotmail.com', 'RNq8FEBrv*', 'Robert Martinez', 'user021', '5589336f'),
(22, 'david72@outlook.com', 'As5UP(tI)o', 'Miranda Nash', 'user022', 'af0661af'),
(23, 'johnsoncatherine@yahoo.com', '+@1uFcPrN^', 'Melissa Thompson', 'user023', 'a0a2cd24'),
(24, 'clintonsnyder@outlook.com', 'i@31S8c3Z#', 'Charlene Bradley', 'user024', 'e71ac589'),
(25, 'andersonteresa@hotmail.com', '+6_8AmBTq4', 'Antonio Horn', 'user025', '51f35225'),
(26, 'nunezkenneth@hotmail.com', '&5(ELW52c8', 'Mary Frank', 'user026', 'e1b3a11b'),
(27, 'steven40@gmail.com', '4x#XLX9w*5', 'Jacob Fritz', 'user027', '106c494f'),
(28, 'christiandavis@hotmail.com', '^RM7OIt&e8', 'Ryan Marshall', 'user028', '4748a8f4'),
(29, 'robert53@hotmail.com', '!_$3ApM3#4', 'Todd Smith', 'user029', '7a912076'),
(30, 'gentrykathleen@gmail.com', '(4HUdnsR4H', 'Victoria Douglas', 'user030', 'ada1aad2'),
(31, 'donnahouse@outlook.com', 'x&2adgEj^Z', 'Samantha Johnson', 'user031', '0f489235'),
(32, 'shanecurry@gmail.com', 'Ei)7iEpv2H', 'Vanessa Jones', 'user032', '6bd4ba4f'),
(33, 'ronald51@hotmail.com', 'XeK24Xfg$2', 'Jacqueline Ramos', 'user033', '6a268b18'),
(34, 'rlopez@gmail.com', '9d6XX6J0X+', 'Johnny Walker', 'user034', '96535d28'),
(35, 'velezdavid@gmail.com', '@$YuVuTMx0', 'Andrea Vasquez', 'user035', '2bdd88ff'),
(36, 'jessicaedwards@yahoo.com', ')9bi!JlReA', 'Anne Smith', 'user036', '264933b1'),
(37, 'eric02@gmail.com', 'v7&!PI@v_x', 'Mary Lee', 'user037', '9d860dd0'),
(38, 'jordankayla@outlook.com', 'bj*3MvA^uJ', 'Mark Kelly', 'user038', '2b740f50'),
(39, 'houstonjeanne@yahoo.com', '%KHEBka60y', 'Carol Edwards MD', 'user039', '5bd369f7'),
(40, 'catherine03@hotmail.com', 'E!64IlFb#b', 'Jennifer Obrien', 'user040', '00d71113'),
(41, 'robert32@gmail.com', '9&1ZT_rI+k', 'Lauren Watts', 'user041', 'dde580ac'),
(42, 'ztaylor@hotmail.com', '%PR7Wshtjl', 'Russell Pratt', 'user042', '85222de1'),
(43, 'asullivan@yahoo.com', 'cF%G48Xqxo', 'Joshua Mitchell', 'user043', '4c8cb8a9'),
(44, 'susanclark@hotmail.com', '!9uC)2Gha6', 'Dawn Evans', 'user044', 'e865004c'),
(45, 'megan54@outlook.com', ')uC883Hdw1', 'Kenneth Lozano', 'user045', 'fb010978'),
(46, 'kroberts@hotmail.com', 'M2V)PBha#E', 'Mrs. Stephanie Peterson', 'user046', 'ea1fb615'),
(47, 'farrellstacey@gmail.com', 'b+Yuii&G_1', 'Jennifer Thompson', 'user047', '68a3a8f1'),
(48, 'xmiller@gmail.com', '^6440))s%U', 'Catherine Davis', 'user048', 'babcad21'),
(49, 'fallen@hotmail.com', '%u7DJxU_q)', 'Joshua Harper', 'user049', '32c3e0d9'),
(50, 'brooke79@outlook.com', 'K+d0(DebtG', 'Jason Rodriguez', 'user050', '8bb77d66'),
(51, 'fergusonangela@hotmail.com', 'y7pOf*Sg*z', 'David Holt', 'user051', '07b0e620'),
(52, 'jonsmith@gmail.com', '7^gNJ8ib*4', 'Michael Glass', 'user052', 'd5fd07d4'),
(53, 'kholmes@gmail.com', '#8z5n6Naii', 'Michael Yoder', 'user053', 'dbb51afc'),
(54, 'grahambrandy@outlook.com', ')$KBfda8u6', 'Jeffrey Bell', 'user054', '1110fde1'),
(55, 'juarezpenny@outlook.com', '&VVCKC9q22', 'Cody Fuller DDS', 'user055', 'e1024f79'),
(56, 'larsonnicholas@outlook.com', '@057Nvm(_@', 'Sarah Jenkins', 'user056', '9d3758a3'),
(57, 'brooke63@hotmail.com', 'iL7Yg_zL#@', 'Richard Kirby', 'user057', 'cbe63d29'),
(58, 'pughsamantha@gmail.com', 'H4ig6jmq)m', 'Natalie Alvarez', 'user058', '2c32a28c'),
(59, 'petersnancy@hotmail.com', '*3WLQKPwB!', 'David Moore', 'user059', '9b388d95'),
(60, 'robertbest@yahoo.com', 'Umd3MYGJV*', 'Joe Walker', 'user060', '10b0cd8f'),
(61, 'harold05@outlook.com', 'c#3#TL)y#M', 'Steven Doyle', 'user061', '0a317a69'),
(62, 'schoi@yahoo.com', '5l0A_K@c(0', 'Lisa Miles', 'user062', '9c938cda'),
(63, 'john18@outlook.com', '_68lV*NpKi', 'Connie Callahan', 'user063', 'b27c8035'),
(64, 'williamtran@outlook.com', 'n!7FSsf6VU', 'Benjamin Jacobs', 'user064', '6c7c5ad0'),
(65, 'scott03@yahoo.com', 'a(Be3mNh0k', 'Timothy Brooks', 'user065', '66e1b851'),
(66, 'alvarezwhitney@hotmail.com', '!3+504Zuo_', 'Miranda Rios', 'user066', 'e1c3d67d'),
(67, 'megan10@gmail.com', 'Bf*0Btlx+v', 'Vanessa Carter', 'user067', 'b3bb41cd'),
(68, 'natasha04@yahoo.com', 'c@9r_QDzC@', 'Courtney Collins', 'user068', 'd9a2cc8d'),
(69, 'haystina@outlook.com', '#rPl4^r(w9', 'Theodore Valdez', 'user069', 'db2513b9'),
(70, 'joneselizabeth@yahoo.com', '(kk@JYSp3P', 'Thomas Burke', 'user070', 'd0a4871e'),
(71, 'brianmayo@outlook.com', 'J72E^2Yeag', 'David Peterson', 'user071', '6ca67497'),
(72, 'donald17@gmail.com', '@e7UXmCCtg', 'Stephanie Rodriguez', 'user072', '35ab4710'),
(73, 'allisonpowell@hotmail.com', 'h^j4URDjWC', 'David Hayes', 'user073', '4b45babb'),
(74, 'jenniferalvarado@yahoo.com', '95OHGv@e*e', 'Nicole Espinoza', 'user074', 'e3466513'),
(75, 'joelhiggins@hotmail.com', 'rY6zdgz7S+', 'Lorraine Villegas', 'user075', '0822d0a3'),
(76, 'toddking@yahoo.com', 'yq2*Y1eO^*', 'Anthony Dorsey', 'user076', '876ef629'),
(77, 'frenchandre@yahoo.com', '*71DlF1hoB', 'Caleb Beck', 'user077', '22609904'),
(78, 'ymaxwell@gmail.com', 'nB5CD_Zy@@', 'Alexander Stewart', 'user078', '171f9e3c'),
(79, 'foxjulie@gmail.com', '*3Vo6bPiqU', 'Leslie Briggs', 'user079', 'd120fff5'),
(80, 'wrightkristin@outlook.com', '_II2+^rd3l', 'Jane Hampton', 'user080', 'ed4694ca'),
(81, 'nlopez@hotmail.com', 'GI($2KnP@f', 'Gina Lewis', 'user081', 'dbdd12e3'),
(82, 'leslie87@hotmail.com', '6l5jPEDr!u', 'Suzanne Maxwell', 'user082', 'f30c9aef'),
(83, 'shelley18@yahoo.com', 'Z_Vb4CieRa', 'Jonathan Jordan', 'user083', '25070fba'),
(84, 'stephendunn@gmail.com', 'G26NYs2b!T', 'Brandy Edwards', 'user084', 'bd83c23f'),
(85, 'david35@hotmail.com', '2%V&xTMc_g', 'Amanda King', 'user085', '8d1a2494'),
(86, 'chase62@gmail.com', ')cM%2A%I5j', 'Stephanie Wright', 'user086', '805d2442'),
(87, 'michaelfitzpatrick@gmail.com', '1)*6iMrZb!', 'Michelle Hood', 'user087', '5434a056'),
(88, 'harmonconnie@gmail.com', '@D@!0iXc6@', 'Tyler Brown', 'user088', 'c0524058'),
(89, 'tinadavis@yahoo.com', 'x&4T3)MdQs', 'Daryl Cooper', 'user089', '7277c1ee'),
(90, 'penny44@gmail.com', 'aneua9YqA$', 'Ronald Mays', 'user090', '8f0f23ef'),
(91, 'steve25@yahoo.com', '!2F7%iFcwu', 'Jared Hernandez', 'user091', 'b0fa5aa2'),
(92, 'shannonpatterson@gmail.com', '^@8CDlkpY%', 'Cynthia Johnson', 'user092', '715893e9'),
(93, 'matthew39@yahoo.com', 'SE6hVvs82^', 'Jeffrey Hardy', 'user093', '0ec0a5c0'),
(94, 'christopher05@hotmail.com', 'XV$(9Ta9Nk', 'Melanie Wolfe', 'user094', '1c1e0116'),
(95, 'olewis@gmail.com', 'uf*ZKr3c%5', 'Stephanie Sparks', 'user095', '70c5b48f'),
(96, 'jennifer79@yahoo.com', '&54Qa@vwQa', 'Jose Thomas', 'user096', '9f54c1f7'),
(97, 'copelandjustin@hotmail.com', '$L73VNbltS', 'Brian Steele', 'user097', '3233fd0b'),
(98, 'ubanks@yahoo.com', 'QG_71WZfFq', 'Andrew Reynolds', 'user098', 'ed939617'),
(99, 'vsimpson@hotmail.com', '#2gMlLlj@0', 'James Davis', 'user099', '62ee3fd0'),
(100, 'justin57@hotmail.com', 'b8Iye(C&+n', 'Robin Larson', 'user100', '4da08855');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sub_category` (`category_id`),
  ADD KEY `street_address_id` (`street_address_id`);

--
-- Indexes for table `service_review`
--
ALTER TABLE `service_review`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `street_address`
--
ALTER TABLE `street_address`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `service`
--
ALTER TABLE `service`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `service_review`
--
ALTER TABLE `service_review`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `street_address`
--
ALTER TABLE `street_address`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `service`
--
ALTER TABLE `service`
  ADD CONSTRAINT `service_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  ADD CONSTRAINT `service_ibfk_2` FOREIGN KEY (`street_address_id`) REFERENCES `street_address` (`id`);

--
-- Constraints for table `service_review`
--
ALTER TABLE `service_review`
  ADD CONSTRAINT `service_review_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `service` (`id`),
  ADD CONSTRAINT `service_review_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
