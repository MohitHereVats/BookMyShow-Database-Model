-- This script populates the database with sample data.
-- It should be run AFTER 01_schema.sql

USE bookmyshow_db;

-- Theatres, Screens, Movies, MovieVersions, and Shows tables should be created as per the previous response.

-- 1. Insert parent data and capture generated IDs

-- Insert a theatre and capture its auto-generated ID
INSERT INTO Theatres (theatre_name, city, address)
VALUES ('PVR: Nexus', 'Varanasi', 'Nexus Mall, Varanasi, Uttar Pradesh');
SET @pvr_nexus_id = LAST_INSERT_ID();

-- Insert screens for that theatre using the captured theatre_id
INSERT INTO Screens (theatre_id, screen_name, technology, capacity)
VALUES (@pvr_nexus_id, 'Audi 1', '4K Dolby 7.1', 150);
SET @pvr_nexus_id_audi1_id = LAST_INSERT_ID();

INSERT INTO Screens (theatre_id, screen_name, technology, capacity)
VALUES (@pvr_nexus_id, 'Audi 2', '4K ATMOS enabled', 200);
SET @pvr_nexus_id_audi2_id = LAST_INSERT_ID();

INSERT INTO Screens (theatre_id, screen_name, technology, capacity)
VALUES (@pvr_nexus_id, 'Audi 3', 'Dolby 7.1', 120);
SET @pvr_nexus_id_audi3_id = LAST_INSERT_ID();

INSERT INTO Screens (theatre_id, screen_name, technology, capacity)
VALUES (@pvr_nexus_id, 'Playhouse', 'Playhouse 4K', 80);
SET @pvr_nexus_id_playhouse_id = LAST_INSERT_ID();

-- Insert core movie data and capture their IDs
INSERT INTO Movies (title, certification, duration_minutes)
VALUES ('Dasara', 'UA', 156);
SET @dasara_movie_id = LAST_INSERT_ID();

INSERT INTO Movies (title, certification, duration_minutes)
VALUES ('Kisi Ka Bhai Kisi Ki Jaan', 'UA', 144);
SET @kbkj_movie_id = LAST_INSERT_ID();

INSERT INTO Movies (title, certification, duration_minutes)
VALUES ('Tu Jhoothi Main Makkaar', 'UA', 160);
SET @tjmm_movie_id = LAST_INSERT_ID();

INSERT INTO Movies (title, certification, duration_minutes)
VALUES ('Avatar: The Way of Water', 'UA', 192);
SET @avatar_movie_id = LAST_INSERT_ID();


-- 2. Insert mapping data (MovieVersions) using captured movie IDs

INSERT INTO MovieVersions (movie_id, language, format)
VALUES (@dasara_movie_id, 'Telugu', '2D');
SET @dasara_version_id = LAST_INSERT_ID();

INSERT INTO MovieVersions (movie_id, language, format)
VALUES (@kbkj_movie_id, 'Hindi', '2D');
SET @kbkj_version_id = LAST_INSERT_ID();

INSERT INTO MovieVersions (movie_id, language, format)
VALUES (@tjmm_movie_id, 'Hindi', '2D');
SET @tjmm_version_id = LAST_INSERT_ID();

INSERT INTO MovieVersions (movie_id, language, format)
VALUES (@avatar_movie_id, 'English', '3D');
SET @avatar_version_id = LAST_INSERT_ID();


-- 3. Insert the final transactional data (Shows) using captured version IDs
-- We assume screen IDs are 1, 2, 3, 4 based on insertion order.

INSERT INTO Shows (movie_version_id, screen_id, show_date, start_time, price_per_seat)
VALUES
-- Dasara (version @dasara_version_id) in screen 1
(@dasara_version_id, @pvr_nexus_id_audi1_id, '2025-04-25', '12:15:00', 250.00),

-- Kisi Ka Bhai Kisi Ki Jaan (version @kbkj_version_id) in screens 1 and 2
(@kbkj_version_id, @pvr_nexus_id_audi2_id, '2025-04-25', '13:00:00', 300.00),
(@kbkj_version_id, @pvr_nexus_id_audi2_id, '2025-04-25', '16:10:00', 300.00),
(@kbkj_version_id, @pvr_nexus_id_audi1_id, '2025-04-25', '18:20:00', 280.00),
(@kbkj_version_id, @pvr_nexus_id_audi2_id, '2025-04-25', '19:20:00', 320.00),
(@kbkj_version_id, @pvr_nexus_id_audi2_id, '2025-04-25', '22:30:00', 250.00),

-- Tu Jhoothi Main Makkaar (version @tjmm_version_id) in screen 3
(@tjmm_version_id, @pvr_nexus_id_audi3_id, '2025-04-25', '13:15:00', 220.00),

-- Avatar: The Way of Water (version @avatar_version_id) in screen 4
(@avatar_version_id, @pvr_nexus_id_playhouse_id, '2025-04-25', '13:20:00', 450.00);
