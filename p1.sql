-- 1. Movies Table
CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    language VARCHAR(50),
    format ENUM('2D', '3D') DEFAULT '2D',
    certification VARCHAR(10)
);

-- 2. Theaters Table
CREATE TABLE theaters (
    theater_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255)
);

-- 3. Shows Table (The bridge)
CREATE TABLE shows (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    theater_id INT,
    movie_id INT,
    show_datetime DATETIME NOT NULL,
    audio_tech VARCHAR(50),
    screen_type VARCHAR(50),
    CONSTRAINT fk_theater FOREIGN KEY (theater_id) REFERENCES theaters(theater_id),
    CONSTRAINT fk_movie FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

INSERT INTO
    movies (title, language, format, certification)
VALUES
    ('Dasara', 'Telugu', '2D', 'UA'),
    ('Kisi Ka Bhai Kisi Ki Jaan', 'Hindi', '2D', 'UA'),
    (
        'Avatar: The Way of Water',
        'English',
        '3D',
        'UA'
    );

INSERT INTO
    theaters (name, location)
VALUES
    ('PVR: Nexus', 'Surat');

INSERT INTO
    shows (
        theater_id,
        movie_id,
        show_datetime,
        audio_tech,
        screen_type
    )
VALUES
    (1, 1, '2026-04-25 12:15:00', 'Dolby 7.1', '4K'),
    (1, 2, '2026-04-25 13:00:00', 'ATMOS', '4K'),
    (1, 2, '2026-04-25 16:10:00', 'ATMOS', '4K');