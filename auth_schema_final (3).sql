-- ================================
-- AUTH DATABASE SCHEMA
-- Matches existing auth_db
-- ================================

CREATE DATABASE IF NOT EXISTS auth_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE auth_db;

-- =================================
-- USERS_AUTH TABLE
-- =================================
CREATE TABLE IF NOT EXISTS `users_auth` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `role` enum('ADMIN','INSTRUCTOR','STUDENT') NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` enum('ACTIVE','DISABLED') DEFAULT 'ACTIVE',
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB
  AUTO_INCREMENT=92
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;

