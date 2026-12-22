CREATE TABLE member(member_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE, joined DATE NOT NULL);
CREATE TABLE trainer(trainer_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(80) NOT NULL,
  speciality VARCHAR(40) NOT NULL);
CREATE TABLE class_type(type_id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(40) NOT NULL UNIQUE,
  duration_min INT NOT NULL CHECK (duration_min>0));
CREATE TABLE session(session_id INT AUTO_INCREMENT PRIMARY KEY, type_id INT NOT NULL,
  trainer_id INT NOT NULL, start_time DATETIME NOT NULL, capacity INT NOT NULL CHECK (capacity>0),
  UNIQUE(trainer_id,start_time),
  FOREIGN KEY(type_id) REFERENCES class_type(type_id),
  FOREIGN KEY(trainer_id) REFERENCES trainer(trainer_id));
CREATE TABLE booking(member_id INT NOT NULL, session_id INT NOT NULL,
  booked_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status ENUM('booked','cancelled') NOT NULL DEFAULT 'booked',
  PRIMARY KEY(member_id,session_id),
  FOREIGN KEY(member_id) REFERENCES member(member_id),
  FOREIGN KEY(session_id) REFERENCES session(session_id));
