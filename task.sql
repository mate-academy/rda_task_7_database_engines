CREATE DATABASE ShopDB;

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

-- MyISAM: read-heavy table with persistent data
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

-- CSV: supports CSV file import and export
CREATE TABLE ProductReporting (
    `Date` DATE,
    ProductName VARCHAR(50),
    Orders INT
) ENGINE=CSV;