USE bookmyshow_db;

-- P2 Solution: List all shows on a given date at a given theatre
-- along with their respective show timings.

SELECT
    m.title,
    m.certification,
    mv.language,
    mv.format,
    s.show_date,
    s.start_time,
    sc.technology
FROM Shows s
JOIN MovieVersions mv ON s.movie_version_id = mv.movie_version_id
JOIN Movies m ON mv.movie_id = m.movie_id
JOIN Screens sc ON s.screen_id = sc.screen_id
JOIN Theatres t ON sc.theatre_id = t.theatre_id
WHERE
    t.theatre_name = 'PVR: Nexus' AND s.show_date = '2025-04-25'
ORDER BY
    m.title,
    s.start_time;
