
CREATE DATABASE IF NOT EXISTS ShopDB;

USE ShopDB;

-- InnoDB: transactional storage engine
CREATE TABLE Countries (
    ID INT,
    Name VARCHAR(50),
    PRIMARY KEY (ID)
) ENGINE=InnoDB;

-- MEMORY: fast in-memory cache; data can be lost after restart
CREATE TABLE GeoIPCache (
    ID INT,
    IPRange VARCHAR(50),
    CountryID INT
) ENGINE=MEMORY;

-- MyISAM: persistent storage, optimized for read-heavy workloads
CREATE TABLE ProductDescription (
    ID INT,
    Description TEXT,
    ProductID INT,
    CountryID INT
) ENGINE=MyISAM;

-- BLACKHOLE: accepts data but does not store it
CREATE TABLE Logs (
    ID INT,
    `Timestamp` DATETIME,
    Message TEXT
) ENGINE=BLACKHOLE;

-- CSV: supports CSV import/export; does not support NULL values
CREATE TABLE ProductReporting (
    `Date` DATE NOT NULL,
    ProductName VARCHAR(50) NOT NULL,
    Orders INT NOT NULL
) ENGINE=CSV;
