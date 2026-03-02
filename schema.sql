-- Campus Study Group & Session Management
-- MySQL 8.0+ compatible schema

CREATE TABLE Student (
    studentId    INT            AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(255)   NOT NULL,
    email        VARCHAR(255)   NOT NULL UNIQUE,
    gradYear     INT            NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE StudyGroup (
    groupId      INT            AUTO_INCREMENT PRIMARY KEY,
    groupName    VARCHAR(255)   NOT NULL,
    description  TEXT           NOT NULL,
    courseCode   VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Room (
    roomId       INT            AUTO_INCREMENT PRIMARY KEY,
    buildingName VARCHAR(255)   NOT NULL,
    roomNumber   VARCHAR(20)    NOT NULL,
    UNIQUE KEY uq_room (buildingName, roomNumber)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Topic (
    topicId      INT            AUTO_INCREMENT PRIMARY KEY,
    topicName    VARCHAR(255)   NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Session (
    sessionId    INT            AUTO_INCREMENT PRIMARY KEY,
    groupId      INT            NOT NULL,
    roomId       INT            NOT NULL,
    title        VARCHAR(255)   NOT NULL,
    startTime    DATETIME       NOT NULL,
    endTime      DATETIME       NOT NULL,
    CONSTRAINT chk_session_times CHECK (startTime < endTime),
    FOREIGN KEY (groupId) REFERENCES StudyGroup(groupId) ON DELETE CASCADE,
    FOREIGN KEY (roomId)  REFERENCES Room(roomId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Membership (
    studentId    INT            NOT NULL,
    groupId      INT            NOT NULL,
    role         VARCHAR(50)    NOT NULL DEFAULT 'member',
    joinedDate   DATE           NOT NULL,
    PRIMARY KEY (studentId, groupId),
    FOREIGN KEY (studentId) REFERENCES Student(studentId),
    FOREIGN KEY (groupId)   REFERENCES StudyGroup(groupId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE Attendance (
    studentId      INT          NOT NULL,
    sessionId      INT          NOT NULL,
    present        TINYINT      NOT NULL,
    attendanceNote TEXT,
    PRIMARY KEY (studentId, sessionId),
    CONSTRAINT chk_present CHECK (present IN (0, 1)),
    FOREIGN KEY (studentId) REFERENCES Student(studentId),
    FOREIGN KEY (sessionId) REFERENCES Session(sessionId) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE SessionTopic (
    sessionId    INT            NOT NULL,
    topicId      INT            NOT NULL,
    PRIMARY KEY (sessionId, topicId),
    FOREIGN KEY (sessionId) REFERENCES Session(sessionId) ON DELETE CASCADE,
    FOREIGN KEY (topicId)   REFERENCES Topic(topicId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
