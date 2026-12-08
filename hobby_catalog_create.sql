-- ============================================================
-- HOBBY CATALOG - 1. adatbazis es tablak letrehozasa
-- Futtasd elsokent, utana: hobby_catalog_data.sql
--
-- VIGYAZAT: minden tablat TOROL es uresen hoz letre, az adatok elvesznek!
-- Csak ures vagy helyi adatbazison futtasd, SOHA a kozos szerveren (prod/dev).
-- ============================================================

CREATE DATABASE IF NOT EXISTS hobby_catalog
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_hungarian_ci;

USE hobby_catalog;

-- the tables refer to each other, so they can be dropped in any order
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS users;
CREATE TABLE users (
  userId INT PRIMARY KEY,
  firstName VARCHAR(100) NOT NULL,
  lastName VARCHAR(100) NOT NULL,
  userName VARCHAR(30) NOT NULL UNIQUE,
  email VARCHAR(254) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(15) NOT NULL,
  status TINYINT NOT NULL
);

DROP TABLE IF EXISTS clubs;
CREATE TABLE clubs (
  clubId INT PRIMARY KEY,
  name VARCHAR(150) NOT NULL UNIQUE,
  description LONGTEXT NOT NULL,
  email VARCHAR(254) NOT NULL UNIQUE,
  phone VARCHAR(30) NOT NULL UNIQUE,
  websiteURL VARCHAR(2048) NOT NULL,
  logoURL VARCHAR(2048) NOT NULL,
  rating DECIMAL(2,1) NOT NULL,
  reviewCount INT NULL,
  address VARCHAR(254) NOT NULL,
  zipCode INT NOT NULL,
  city VARCHAR(254) NOT NULL
);

DROP TABLE IF EXISTS categories;
CREATE TABLE categories (
  categoryId INT PRIMARY KEY,
  name VARCHAR(45) NOT NULL UNIQUE,
  parentId INT NULL
);

DROP TABLE IF EXISTS clubCategories;
CREATE TABLE clubCategories (
  categories_categoryId INT NOT NULL,
  clubs_clubId INT NOT NULL,
  FOREIGN KEY (categories_categoryId) REFERENCES categories (categoryId),
  FOREIGN KEY (clubs_clubId) REFERENCES clubs (clubId)
);

DROP TABLE IF EXISTS messages;
CREATE TABLE messages (
  messageId INT PRIMARY KEY,
  categoryId INT NOT NULL,
  chatType VARCHAR(45) NOT NULL,
  message VARCHAR(2048) NOT NULL,
  createdAt DATETIME NOT NULL,
  users_userId INT NOT NULL,
  clubs_clubId INT NOT NULL,
  FOREIGN KEY (users_userId) REFERENCES users (userId),
  FOREIGN KEY (clubs_clubId) REFERENCES clubs (clubId)
);

DROP TABLE IF EXISTS price;
CREATE TABLE price (
  priceId INT PRIMARY KEY,
  adult INT NULL,
  student INT NULL,
  clubs_clubId INT NOT NULL UNIQUE, -- one price row per club, or /api/clubs lists the club twice
  FOREIGN KEY (clubs_clubId) REFERENCES clubs (clubId)
);

DROP TABLE IF EXISTS reviews;
CREATE TABLE reviews (
  reviewId INT PRIMARY KEY,
  rating DECIMAL(2,1) NOT NULL,
  comment VARCHAR(2048) NOT NULL,
  createdAt DATE NOT NULL,
  users_userId INT NOT NULL,
  clubs_clubId INT NOT NULL,
  FOREIGN KEY (users_userId) REFERENCES users (userId),
  FOREIGN KEY (clubs_clubId) REFERENCES clubs (clubId)
);

SET FOREIGN_KEY_CHECKS = 1;
