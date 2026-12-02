-- MariaDB

DROP TABLE IF EXISTS Reaction;
DROP TABLE IF EXISTS Post;
DROP TABLE IF EXISTS User;

CREATE TABLE User (
  Id           INT NOT NULL AUTO_INCREMENT,
  Name         VARCHAR(64) NOT NULL,
  RegisterDate DATETIME NOT NULL,
  PRIMARY KEY (Id)
);

CREATE TABLE Post (
  Id          INT NOT NULL AUTO_INCREMENT,
  Headline    VARCHAR(64) NOT NULL,
  Text        VARCHAR(256) NOT NULL,
  PublishDate DATETIME NOT NULL,
  Reaction    INT NOT NULL,
  UserID      INT NOT NULL,
  PRIMARY KEY (Id),
  FOREIGN KEY (UserID) REFERENCES User(Id)
);

CREATE TABLE Reaction (
  Id           INT NOT NULL AUTO_INCREMENT,
  Type         VARCHAR(128) NOT NULL,
  UserID       INT NOT NULL,
  PostID       INT NOT NULL,
  ReactionDate DATE NOT NULL,
  PRIMARY KEY (Id),
  FOREIGN KEY (UserID) REFERENCES User(Id),
  FOREIGN KEY (PostID) REFERENCES Post(Id)
);

-- Users
INSERT INTO User (Name, RegisterDate) VALUES
('Alice Johnson', '2024-01-15 09:30:00'),
('Bob Smith', '2024-02-10 14:20:00'),
('Charlie Brown', '2024-03-05 08:15:00'),
('Diana Miller', '2024-04-12 16:45:00'),
('Ethan Davis', '2024-05-20 11:10:00');

-- Posts
INSERT INTO Post (Headline, Text, PublishDate, Reaction, UserID) VALUES
('My First Post', 'Hello everyone, this is my first post on this platform!', '2024-06-01 10:00:00', 5, 1),
('Travel Adventures', 'I recently visited Sweden and it was amazing.', '2024-06-05 15:30:00', 8, 2),
('Cooking Tips', 'Here are some easy recipes for beginners.', '2024-06-10 12:15:00', 3, 3),
('Tech Trends 2024', 'AI and cloud computing continue to grow rapidly.', '2024-06-12 09:45:00', 10, 4),
('Weekend Hike', 'Spent the weekend hiking in the mountains.', '2024-06-15 18:20:00', 6, 5);

-- Reactions
INSERT INTO Reaction (Type, UserID, PostID, ReactionDate) VALUES
('Like', 2, 1, '2024-06-01'),
('Love', 3, 1, '2024-06-01'),
('Like', 4, 1, '2024-06-02'),
('Wow', 5, 1, '2024-06-02'),
('Like', 1, 1, '2024-06-03'),

('Like', 1, 2, '2024-06-05'),
('Like', 3, 2, '2024-06-05'),
('Love', 4, 2, '2024-06-06'),
('Wow', 5, 2, '2024-06-06'),
('Like', 2, 2, '2024-06-07'),
('Like', 1, 2, '2024-06-07'),
('Love', 3, 2, '2024-06-08'),
('Haha', 4, 2, '2024-06-08'),

('Like', 1, 3, '2024-06-10'),
('Love', 2, 3, '2024-06-10'),
('Like', 5, 3, '2024-06-11'),

('Like', 1, 4, '2024-06-12'),
('Like', 2, 4, '2024-06-12'),
('Love', 3, 4, '2024-06-12'),
('Wow', 5, 4, '2024-06-13'),
('Like', 4, 4, '2024-06-13'),
('Love', 1, 4, '2024-06-14'),
('Like', 2, 4, '2024-06-14'),
('Wow', 3, 4, '2024-06-14'),
('Like', 5, 4, '2024-06-15'),
('Haha', 1, 4, '2024-06-15'),

('Like', 1, 5, '2024-06-15'),
('Love', 2, 5, '2024-06-16'),
('Like', 3, 5, '2024-06-16'),
('Wow', 4, 5, '2024-06-17'),
('Like', 5, 5, '2024-06-17'),
('Love', 1, 5, '2024-06-18');

-- ----------------------------------------------------------------

-- 2.
INSERT INTO User (Name, RegisterDate)
VALUES ('Darth Vader', '2024-02-02');

SELECT * FROM User;

-- 3.
UPDATE User
SET User.Name = 'Luke Skywalker'
WHERE User.Id = 6;

-- 4.
SELECT User.Name FROM User

/*
 Om order har productID s[ kan man bara ha 1 product per order


 */