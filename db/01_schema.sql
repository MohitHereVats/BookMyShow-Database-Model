-- This script creates the database schema for the BookMyShow project.

DROP DATABASE IF EXISTS bookmyshow_db;
CREATE DATABASE bookmyshow_db;
USE bookmyshow_db;

-- Create the Theatres table
CREATE TABLE Theatres (
    theatre_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_name VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(255)
);

-- Create the Movies table (stores core movie data)
CREATE TABLE Movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    certification VARCHAR(10),
    duration_minutes INT
);

-- Create the MovieVersions table to handle different languages and formats
CREATE TABLE MovieVersions (
    movie_version_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    language VARCHAR(50) NOT NULL,
    format VARCHAR(10) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    UNIQUE (movie_id, language, format)
);

-- Create the Screens table
CREATE TABLE Screens (
    screen_id INT PRIMARY KEY AUTO_INCREMENT,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(100) NOT NULL,
    technology VARCHAR(255),
    capacity INT,
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

-- Create the Shows table (links everything for a specific screening)
CREATE TABLE Shows (
    show_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_version_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    start_time TIME NOT NULL,
    price_per_seat DECIMAL(8, 2) NOT NULL,
    FOREIGN KEY (movie_version_id) REFERENCES MovieVersions(movie_version_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);
