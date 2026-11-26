/*
SQLyog Community v13.0.1 (64 bit)
MySQL - 8.0.22 : Database - career
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`career` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `career`;

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group` */

/*Table structure for table `auth_group_permissions` */

DROP TABLE IF EXISTS `auth_group_permissions`;

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group_permissions` */

/*Table structure for table `auth_permission` */

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_permission` */

insert  into `auth_permission`(`id`,`name`,`content_type_id`,`codename`) values 
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add application',7,'add_application'),
(26,'Can change application',7,'change_application'),
(27,'Can delete application',7,'delete_application'),
(28,'Can view application',7,'view_application'),
(29,'Can add college',8,'add_college'),
(30,'Can change college',8,'change_college'),
(31,'Can delete college',8,'delete_college'),
(32,'Can view college',8,'view_college'),
(33,'Can add company',9,'add_company'),
(34,'Can change company',9,'change_company'),
(35,'Can delete company',9,'delete_company'),
(36,'Can view company',9,'view_company'),
(37,'Can add login',10,'add_login'),
(38,'Can change login',10,'change_login'),
(39,'Can delete login',10,'delete_login'),
(40,'Can view login',10,'view_login'),
(41,'Can add student',11,'add_student'),
(42,'Can change student',11,'change_student'),
(43,'Can delete student',11,'delete_student'),
(44,'Can view student',11,'view_student'),
(45,'Can add staff',12,'add_staff'),
(46,'Can change staff',12,'change_staff'),
(47,'Can delete staff',12,'delete_staff'),
(48,'Can view staff',12,'view_staff'),
(49,'Can add resume',13,'add_resume'),
(50,'Can change resume',13,'change_resume'),
(51,'Can delete resume',13,'delete_resume'),
(52,'Can view resume',13,'view_resume'),
(53,'Can add notification',14,'add_notification'),
(54,'Can change notification',14,'change_notification'),
(55,'Can delete notification',14,'delete_notification'),
(56,'Can view notification',14,'view_notification'),
(57,'Can add job_and_vacancy',15,'add_job_and_vacancy'),
(58,'Can change job_and_vacancy',15,'change_job_and_vacancy'),
(59,'Can delete job_and_vacancy',15,'delete_job_and_vacancy'),
(60,'Can view job_and_vacancy',15,'view_job_and_vacancy'),
(61,'Can add feedback_and_rating',16,'add_feedback_and_rating'),
(62,'Can change feedback_and_rating',16,'change_feedback_and_rating'),
(63,'Can delete feedback_and_rating',16,'delete_feedback_and_rating'),
(64,'Can view feedback_and_rating',16,'view_feedback_and_rating'),
(65,'Can add enquiry',17,'add_enquiry'),
(66,'Can change enquiry',17,'change_enquiry'),
(67,'Can delete enquiry',17,'delete_enquiry'),
(68,'Can view enquiry',17,'view_enquiry'),
(69,'Can add course',18,'add_course'),
(70,'Can change course',18,'change_course'),
(71,'Can delete course',18,'delete_course'),
(72,'Can view course',18,'view_course'),
(73,'Can add complaint',19,'add_complaint'),
(74,'Can change complaint',19,'change_complaint'),
(75,'Can delete complaint',19,'delete_complaint'),
(76,'Can view complaint',19,'view_complaint');

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user` */

insert  into `auth_user`(`id`,`password`,`last_login`,`is_superuser`,`username`,`first_name`,`last_name`,`email`,`is_staff`,`is_active`,`date_joined`) values 
(1,'pbkdf2_sha256$260000$grQI9hYqJL01qNSLFXezDW$WdGzxK1oNhMR/xy8CISTKc96GjltawZmof4o2VzfuiM=','2024-02-07 13:15:12.158162',1,'admin','','','admin@gmail.com',1,1,'2024-02-03 04:52:56.184361');

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user_groups` */

/*Table structure for table `auth_user_user_permissions` */

DROP TABLE IF EXISTS `auth_user_user_permissions`;

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user_user_permissions` */

/*Table structure for table `capp_application` */

DROP TABLE IF EXISTS `capp_application`;

CREATE TABLE `capp_application` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `status` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `STUDENT_id` bigint NOT NULL,
  `VACCANCY_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_application_STUDENT_id_685055cd_fk_Capp_student_id` (`STUDENT_id`),
  KEY `Capp_application_VACCANCY_id_63b72d71_fk_Capp_job_and_vacancy_id` (`VACCANCY_id`),
  CONSTRAINT `Capp_application_STUDENT_id_685055cd_fk_Capp_student_id` FOREIGN KEY (`STUDENT_id`) REFERENCES `capp_student` (`id`),
  CONSTRAINT `Capp_application_VACCANCY_id_63b72d71_fk_Capp_job_and_vacancy_id` FOREIGN KEY (`VACCANCY_id`) REFERENCES `capp_job_and_vacancy` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_application` */

insert  into `capp_application`(`id`,`status`,`date`,`STUDENT_id`,`VACCANCY_id`) values 
(7,'accepted','2024-02-05',1,3),
(21,'pending','2024-02-07',3,2),
(22,'pending','2024-02-07',3,2),
(23,'pending','2024-02-07',3,4),
(24,'rejected','2024-02-07',3,4),
(25,'pending','2024-02-07',1,2),
(26,'pending','2024-02-07',1,2),
(27,'pending','2024-02-07',1,2),
(28,'pending','2024-02-07',1,2),
(29,'pending','2024-02-07',1,2);

/*Table structure for table `capp_college` */

DROP TABLE IF EXISTS `capp_college`;

CREATE TABLE `capp_college` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `post` varchar(100) NOT NULL,
  `pin` int NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `STAFF_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_college_STAFF_id_4df204ba_fk_Capp_staff_id` (`STAFF_id`),
  CONSTRAINT `Capp_college_STAFF_id_4df204ba_fk_Capp_staff_id` FOREIGN KEY (`STAFF_id`) REFERENCES `capp_staff` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_college` */

insert  into `capp_college`(`id`,`name`,`place`,`post`,`pin`,`phone`,`email`,`image`,`STAFF_id`) values 
(1,'Devagiri','Calicut','Calicut',654321,9876543212,'devagiri@gmail.com','devagiri.jpg',1),
(2,'ABC','Calicut','Calicut',654321,9123456789,'abc@gmail.com','img2.jpeg',1);

/*Table structure for table `capp_company` */

DROP TABLE IF EXISTS `capp_company`;

CREATE TABLE `capp_company` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cname` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `post` varchar(100) NOT NULL,
  `pin` int NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_company_LOGIN_id_8a1e51a0_fk_Capp_login_id` (`LOGIN_id`),
  CONSTRAINT `Capp_company_LOGIN_id_8a1e51a0_fk_Capp_login_id` FOREIGN KEY (`LOGIN_id`) REFERENCES `capp_login` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_company` */

insert  into `capp_company`(`id`,`cname`,`place`,`post`,`pin`,`phone`,`email`,`image`,`LOGIN_id`) values 
(1,'Infosys','Cochin','Cochin',654321,9876543213,'infosys@gmail.com','img4.jpeg',3),
(2,'TCS','Mumbai','Mumbai',653421,9123456785,'tcs@gmail.com','img4.jpeg',5);

/*Table structure for table `capp_complaint` */

DROP TABLE IF EXISTS `capp_complaint`;

CREATE TABLE `capp_complaint` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `complaint` varchar(100) NOT NULL,
  `reply` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `STUDENT_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_complaint_STUDENT_id_80ca3dc7_fk_Capp_student_id` (`STUDENT_id`),
  CONSTRAINT `Capp_complaint_STUDENT_id_80ca3dc7_fk_Capp_student_id` FOREIGN KEY (`STUDENT_id`) REFERENCES `capp_student` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_complaint` */

insert  into `capp_complaint`(`id`,`complaint`,`reply`,`date`,`STUDENT_id`) values 
(1,'ytytyt','pending','2024-02-04',1),
(7,'hloo','pending','2024-02-04',1),
(8,'bad','pending','2024-02-07',1);

/*Table structure for table `capp_course` */

DROP TABLE IF EXISTS `capp_course`;

CREATE TABLE `capp_course` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `details` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `COLLEGE_id` bigint NOT NULL,
  `area` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_course_COLLEGE_id_78f04a1a_fk_Capp_college_id` (`COLLEGE_id`),
  CONSTRAINT `Capp_course_COLLEGE_id_78f04a1a_fk_Capp_college_id` FOREIGN KEY (`COLLEGE_id`) REFERENCES `capp_college` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_course` */

insert  into `capp_course`(`id`,`name`,`details`,`date`,`COLLEGE_id`,`area`) values 
(1,'BCA','3 Year','2024-02-06',1,'Science & Technology'),
(2,'BSc Computer Science','3 Year','2024-02-06',2,'Science & Technology'),
(3,'BCom Finanace','3 Year','2024-02-06',1,'Commerce'),
(4,'BCom CA','3 Year','2024-02-06',1,'Commerce');

/*Table structure for table `capp_enquiry` */

DROP TABLE IF EXISTS `capp_enquiry`;

CREATE TABLE `capp_enquiry` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `enquiries` varchar(100) NOT NULL,
  `reply` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `STAFF_id` bigint NOT NULL,
  `STUDENT_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_enquiry_STAFF_id_46f2606f_fk_Capp_staff_id` (`STAFF_id`),
  KEY `Capp_enquiry_STUDENT_id_af6fa2ab_fk_Capp_student_id` (`STUDENT_id`),
  CONSTRAINT `Capp_enquiry_STAFF_id_46f2606f_fk_Capp_staff_id` FOREIGN KEY (`STAFF_id`) REFERENCES `capp_staff` (`id`),
  CONSTRAINT `Capp_enquiry_STUDENT_id_af6fa2ab_fk_Capp_student_id` FOREIGN KEY (`STUDENT_id`) REFERENCES `capp_student` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_enquiry` */

insert  into `capp_enquiry`(`id`,`enquiries`,`reply`,`date`,`STAFF_id`,`STUDENT_id`) values 
(1,'Hi','pending','2024-02-03',1,1),
(6,'ghgh','pending','2024-02-03',1,1),
(7,'eeee','pending','2024-02-03',1,1),
(8,'Help','pending','2024-02-04',2,1),
(9,'zhdh','pending','2024-02-07',2,1);

/*Table structure for table `capp_feedback_and_rating` */

DROP TABLE IF EXISTS `capp_feedback_and_rating`;

CREATE TABLE `capp_feedback_and_rating` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `feedback` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `rate` varchar(100) NOT NULL,
  `STUDENT_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_feedback_and_rating_STUDENT_id_9c5672b6_fk_Capp_student_id` (`STUDENT_id`),
  CONSTRAINT `Capp_feedback_and_rating_STUDENT_id_9c5672b6_fk_Capp_student_id` FOREIGN KEY (`STUDENT_id`) REFERENCES `capp_student` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_feedback_and_rating` */

insert  into `capp_feedback_and_rating`(`id`,`feedback`,`date`,`rate`,`STUDENT_id`) values 
(1,'tyty','2024-02-04','2.0',1),
(2,'uiui','2024-02-04','3.0',1),
(3,'good','2024-02-07','2.0',1);

/*Table structure for table `capp_job_and_vacancy` */

DROP TABLE IF EXISTS `capp_job_and_vacancy`;

CREATE TABLE `capp_job_and_vacancy` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `details` varchar(100) NOT NULL,
  `qualification` varchar(100) NOT NULL,
  `last_date` date NOT NULL,
  `no_of_vaccancy` int NOT NULL,
  `COMPANY_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_job_and_vacancy_COMPANY_id_a59e3958_fk_Capp_company_id` (`COMPANY_id`),
  CONSTRAINT `Capp_job_and_vacancy_COMPANY_id_a59e3958_fk_Capp_company_id` FOREIGN KEY (`COMPANY_id`) REFERENCES `capp_company` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_job_and_vacancy` */

insert  into `capp_job_and_vacancy`(`id`,`name`,`details`,`qualification`,`last_date`,`no_of_vaccancy`,`COMPANY_id`) values 
(1,'Frontend Developer','Full Time','B.Tech','2024-02-15',5,1),
(2,'Marketting','Full Time','Any Degree','2024-02-25',2,2),
(3,'Flutter Developer','Python Dart Java c SQL','B.Tech,BSc, BCA','2024-03-22',6,1),
(4,'Business Analyst','Full Time','B.Com,M.Com.','2024-02-07',5,1);

/*Table structure for table `capp_login` */

DROP TABLE IF EXISTS `capp_login`;

CREATE TABLE `capp_login` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `Username` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `Type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_login` */

insert  into `capp_login`(`id`,`Username`,`Password`,`Type`) values 
(1,'admin','123','admin'),
(2,'staff','123','staff'),
(3,'infosys','123','company'),
(4,'arun','123','student'),
(5,'tcs','123','company'),
(6,'abcd','123','student'),
(8,'abcd','123','student'),
(9,'Kavya','123','staff'),
(10,'aswin','Aswinpk18','student'),
(11,'akshay','Akshaypk18','student');

/*Table structure for table `capp_notification` */

DROP TABLE IF EXISTS `capp_notification`;

CREATE TABLE `capp_notification` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `notification` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `STAFF_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_notification_STAFF_id_25cbc7d4_fk_Capp_staff_id` (`STAFF_id`),
  CONSTRAINT `Capp_notification_STAFF_id_25cbc7d4_fk_Capp_staff_id` FOREIGN KEY (`STAFF_id`) REFERENCES `capp_staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_notification` */

/*Table structure for table `capp_resume` */

DROP TABLE IF EXISTS `capp_resume`;

CREATE TABLE `capp_resume` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `score` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `resume` varchar(100) NOT NULL,
  `APPLICATION_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_resume_APPLICATION_id_14f341db_fk_Capp_application_id` (`APPLICATION_id`),
  CONSTRAINT `Capp_resume_APPLICATION_id_14f341db_fk_Capp_application_id` FOREIGN KEY (`APPLICATION_id`) REFERENCES `capp_application` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_resume` */

insert  into `capp_resume`(`id`,`score`,`date`,`resume`,`APPLICATION_id`) values 
(7,'20.303047565772367','2024-02-05','20240205-121408.pdf',7),
(21,'0.0','2024-02-07','20240207-145717.pdf',21),
(22,'0.0','2024-02-07','20240207-145741.pdf',22),
(23,'14.458880781356399','2024-02-07','20240207-155141.pdf',23),
(24,'14.458880781356399','2024-02-07','20240207-162108.pdf',24),
(25,'16.695677422593644','2024-02-07','20240207-181616.pdf',25),
(26,'16.695677422593644','2024-02-07','20240207-181710.pdf',26),
(27,'16.695677422593644','2024-02-07','20240207-181813.pdf',27),
(28,'16.695677422593644','2024-02-07','20240207-181834.pdf',28),
(29,'16.695677422593644','2024-02-07','20240207-183837.pdf',29);

/*Table structure for table `capp_staff` */

DROP TABLE IF EXISTS `capp_staff`;

CREATE TABLE `capp_staff` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `post` varchar(100) NOT NULL,
  `pin` int NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_staff_LOGIN_id_3a900d95_fk_Capp_login_id` (`LOGIN_id`),
  CONSTRAINT `Capp_staff_LOGIN_id_3a900d95_fk_Capp_login_id` FOREIGN KEY (`LOGIN_id`) REFERENCES `capp_login` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_staff` */

insert  into `capp_staff`(`id`,`fname`,`lname`,`place`,`post`,`pin`,`phone`,`email`,`image`,`LOGIN_id`) values 
(1,'Meera','K P','Calicut','Calicut',654321,9876543213,'meera@gmail.com','img2.jpeg',2),
(2,'Kavya','P K','Wayanad','Kalpetta',673579,9207391867,'kavya@gmail.com','img2.jpeg',9);

/*Table structure for table `capp_student` */

DROP TABLE IF EXISTS `capp_student`;

CREATE TABLE `capp_student` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `post` varchar(100) NOT NULL,
  `pin` int NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Capp_student_LOGIN_id_a4a10db6_fk_Capp_login_id` (`LOGIN_id`),
  CONSTRAINT `Capp_student_LOGIN_id_a4a10db6_fk_Capp_login_id` FOREIGN KEY (`LOGIN_id`) REFERENCES `capp_login` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `capp_student` */

insert  into `capp_student`(`id`,`fname`,`lname`,`place`,`post`,`pin`,`phone`,`email`,`image`,`LOGIN_id`) values 
(1,'Arun','A P','Calicut','Calicut',654321,9876543212,'arun@gmail.com','img2.jpeg',4),
(2,'a','b','c','d',654321,9876543212,'a@gmail.com','20240204-094031.jpg',8),
(3,'Aswin','P K','Calicut','Calicut',673879,9876544321,'aswin@gmail.com','20240207-140815.jpg',10),
(4,'Akshay','P K','Calicut','Calicut',657918,9876543215,'akshay@gmail.com','20240207-141150.jpg',11);

/*Table structure for table `django_admin_log` */

DROP TABLE IF EXISTS `django_admin_log`;

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_admin_log` */

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(4,'auth','user'),
(7,'Capp','application'),
(8,'Capp','college'),
(9,'Capp','company'),
(19,'Capp','complaint'),
(18,'Capp','course'),
(17,'Capp','enquiry'),
(16,'Capp','feedback_and_rating'),
(15,'Capp','job_and_vacancy'),
(10,'Capp','login'),
(14,'Capp','notification'),
(13,'Capp','resume'),
(12,'Capp','staff'),
(11,'Capp','student'),
(5,'contenttypes','contenttype'),
(6,'sessions','session');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'Capp','0001_initial','2024-02-03 04:51:49.790803'),
(2,'contenttypes','0001_initial','2024-02-03 04:51:49.844466'),
(3,'auth','0001_initial','2024-02-03 04:51:50.407060'),
(4,'admin','0001_initial','2024-02-03 04:51:50.564835'),
(5,'admin','0002_logentry_remove_auto_add','2024-02-03 04:51:50.580520'),
(6,'admin','0003_logentry_add_action_flag_choices','2024-02-03 04:51:50.580520'),
(7,'contenttypes','0002_remove_content_type_name','2024-02-03 04:51:50.722741'),
(8,'auth','0002_alter_permission_name_max_length','2024-02-03 04:51:50.817181'),
(9,'auth','0003_alter_user_email_max_length','2024-02-03 04:51:50.849293'),
(10,'auth','0004_alter_user_username_opts','2024-02-03 04:51:50.849293'),
(11,'auth','0005_alter_user_last_login_null','2024-02-03 04:51:50.896417'),
(12,'auth','0006_require_contenttypes_0002','2024-02-03 04:51:50.896417'),
(13,'auth','0007_alter_validators_add_error_messages','2024-02-03 04:51:50.912090'),
(14,'auth','0008_alter_user_username_max_length','2024-02-03 04:51:50.959585'),
(15,'auth','0009_alter_user_last_name_max_length','2024-02-03 04:51:51.022370'),
(16,'auth','0010_alter_group_name_max_length','2024-02-03 04:51:51.046360'),
(17,'auth','0011_update_proxy_permissions','2024-02-03 04:51:51.054375'),
(18,'auth','0012_alter_user_first_name_max_length','2024-02-03 04:51:51.101595'),
(19,'sessions','0001_initial','2024-02-03 04:51:51.148987'),
(20,'Capp','0002_alter_resume_resume','2024-02-04 12:59:14.129463'),
(21,'Capp','0003_course_area','2024-02-06 03:15:10.832793');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_session` */

insert  into `django_session`(`session_key`,`session_data`,`expire_date`) values 
('4jiufkcmfeetwt4ucp3fvdi1huphtkeh','.eJxVjDsOwjAQBe_iGlmx119Kes4QrXcNDkS2FCcV4u4QKU3amXnvI-aJxRUuYsRtLePW8zLuRChxYgnpnesu-IX12SS1ui5TknsiD9vlvXGeb0d7OijYy3-dDCt2mLMLgTRodj6S0yoZ4wmsj85aCjQwauZHRuthsAoggYsqYhDfH1NAOZA:1rWyGl:b7Wu64CJB_t2v7PX-PYpaeAfCFuVHQyo5kTNPRbmex8','2024-02-19 12:40:15.054431'),
('innm4v14rxqmuw3z6qafufhdtceyzi8t','.eJxVjDsOwjAQBe_iGlmx119Kes4QrXcNDkS2FCcV4u4QKU3amXnvI-aJxRUuYsRtLePW8zLuRChxYgnpnesu-IX12SS1ui5TknsiD9vlvXGeb0d7OijYy3-dDCt2mLMLgTRodj6S0yoZ4wmsj85aCjQwauZHRuthsAoggYsqYhDfH1NAOZA:1rXhlg:LI28FofTRB153UvTtC_KyKZU-VoxwPi_dGnhCytre_A','2024-02-21 13:15:12.160703');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
