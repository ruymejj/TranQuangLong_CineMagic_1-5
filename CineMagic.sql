CREATE DATABASE cine_magic;
USE cine_magic;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active' 
        CHECK (status IN ('active', 'maintenance'))
);
CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL DEFAULT 0 
        CHECK (ticket_price >= 0),
    
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Endgame', 181, 13),
('Dune: Part Two', 166, 13),
('Deadpool & Wolverine', 128, 18),
('Inside Out 2', 96, 0);

INSERT INTO rooms (name, max_seats, status) VALUES
('Room 1', 100, 'active'),
('Room 2', 80, 'active'),
('Room 3', 120, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-02 09:00:00', 90000),
(2, 2, '2026-05-02 13:30:00', 100000),
(3, 1, '2026-05-02 18:00:00', 120000),
(4, 2, '2026-05-02 15:45:00', 85000),
(2, 1, '2026-05-02 20:30:00', 110000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyễn A', '0900000001'),
(1, 'Nguyễn B', '0900000002'),
(2, 'Nguyễn C', '0900000003'),
(2, 'Nguyễn D', '0900000004'),
(3, 'Nguyễn E', '0900000005'),
(3, 'Nguyễn F', '0900000006'),
(4, 'Nguyễn G', '0900000007'),
(4, 'Nguyễn H', '0900000008'),
(5, 'Nguyễn I', '0900000009'),
(5, 'Nguyễn K', '0900000010');

