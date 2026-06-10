/* 
========================================================================
 University ERP - Database Schema
 Based on final working ERP DB structure
========================================================================
*/

CREATE DATABASE IF NOT EXISTS erp_db 
    CHARACTER SET utf8mb4 
    COLLATE utf8mb4_0900_ai_ci;

USE erp_db;

-- ---------------------------------------------------------
-- TABLE: students
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `students` (
  `user_id` INT NOT NULL,
  `roll_no` VARCHAR(50) DEFAULT NULL,
  `program` VARCHAR(100) DEFAULT NULL,
  `year` INT DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: instructors
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `instructors` (
  `instructor_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `name` VARCHAR(100) DEFAULT NULL,
  `department` VARCHAR(100) DEFAULT NULL,
  PRIMARY KEY (`instructor_id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: courses
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `courses` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_code` VARCHAR(20) DEFAULT NULL,
  `course_name` VARCHAR(200) DEFAULT NULL,
  `credits` INT DEFAULT NULL,
  PRIMARY KEY (`course_id`),
  UNIQUE KEY `code` (`course_code`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: sections
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `sections` (
  `section_id` INT NOT NULL AUTO_INCREMENT,
  `course_id` INT NOT NULL,
  `instructor_id` INT DEFAULT NULL,
  `day` VARCHAR(20) DEFAULT NULL,
  `start_time` VARCHAR(20) DEFAULT NULL,
  `end_time` VARCHAR(20) DEFAULT NULL,
  `section_name` VARCHAR(100) DEFAULT NULL,
  `capacity` INT NOT NULL,
  PRIMARY KEY (`section_id`),
  UNIQUE KEY `course_id_section` (`course_id`, `section_name`),
  CONSTRAINT `fk_section_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: student_registrations
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `student_registrations` (
  `reg_id` INT NOT NULL AUTO_INCREMENT,
  `student_id` INT DEFAULT NULL,
  `section_id` INT DEFAULT NULL,
  PRIMARY KEY (`reg_id`),
  KEY `student_id` (`student_id`),
  KEY `section_id` (`section_id`),
  CONSTRAINT `fk_reg_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`user_id`),
  CONSTRAINT `fk_reg_section` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: assessments
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `assessments` (
  `assessment_id` INT NOT NULL AUTO_INCREMENT,
  `section_id` INT NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `weight_percent` DECIMAL(6,2) NOT NULL DEFAULT '0.00',
  `max_marks` DECIMAL(8,2) NOT NULL DEFAULT '100.00',
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`assessment_id`),
  KEY `fk_assess_section` (`section_id`),
  CONSTRAINT `fk_assess_section` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=194 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: student_marks
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `student_marks` (
  `mark_id` INT NOT NULL AUTO_INCREMENT,
  `assessment_id` INT NOT NULL,
  `student_id` INT NOT NULL,
  `marks_obtained` DECIMAL(8,2) NOT NULL DEFAULT '0.00',
  `last_updated` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`mark_id`),
  UNIQUE KEY `uq_student_assess` (`assessment_id`,`student_id`),
  KEY `fk_marks_student` (`student_id`),
  CONSTRAINT `fk_marks_assess` FOREIGN KEY (`assessment_id`) REFERENCES `assessments` (`assessment_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_marks_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: grades
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `grades` (
  `grade_id` INT NOT NULL AUTO_INCREMENT,
  `student_id` INT DEFAULT NULL,
  `section_id` INT DEFAULT NULL,
  `grade` VARCHAR(3) DEFAULT NULL,
  `numeric_score` DECIMAL(6,2) DEFAULT NULL,
  PRIMARY KEY (`grade_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ---------------------------------------------------------
-- TABLE: settings (includes maintenance mode)
-- ---------------------------------------------------------
CREATE TABLE IF NOT EXISTS `settings` (
  `setting_key` VARCHAR(50) NOT NULL,
  `setting_value` VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Seed Value
INSERT INTO `settings` (`setting_key`, `setting_value`)
VALUES ('maintenance','OFF')
ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value);


