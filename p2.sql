SELECT
    m.title,
    m.language,
    m.format,
    TIME_FORMAT(s.show_datetime, '%h:%i %p') AS show_time,
    s.audio_tech,
    s.screen_type
FROM
    shows s
    JOIN movies m ON s.movie_id = m.movie_id
    JOIN theaters t ON s.theater_id = t.theater_id
WHERE
    t.name = 'PVR: Nexus'
    AND DATE(s.show_datetime) = '2026-04-25'
ORDER BY
    s.show_datetime;