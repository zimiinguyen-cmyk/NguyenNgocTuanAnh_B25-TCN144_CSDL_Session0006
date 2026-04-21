CREATE DATABASE ss6_b5;
USE ss6_b5;

CREATE TABLE Rooms(
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings(
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT,
    booking_date DATE,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

INSERT INTO Rooms(room_name)
VALUES('Room 101'),
      ('Room 102'),
      ('Room 367'),
      ('Room 404');

INSERT INTO Bookings(room_id, booking_date)
VALUES(1, '2025-01-01'),
      (1, '2025-02-01'),
      (2, '2025-03-01'),
      (NULL, '2025-04-01');

SELECT
    r.room_id,
    r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;