DROP TABLE IF EXISTS Appointments;
CREATE TABLE Appointments (
 AppointmentID INTEGER PRIMARY KEY,
 Age INTEGER,
 Department TEXT,
 Type TEXT,
 WaitMinutes INTEGER,
 Status TEXT,
 Cost REAL
);

INSERT INTO Appointments
 (AppointmentID, Age, Department, Type, WaitMinutes, Status, Cost)
 VALUES
 (1, 34, 'Cardiology', 'New', 25, 'Completed', 180),
 (2, 58, 'Cardiology', 'Follow-up', 40, 'Completed', 120),
 (3, 45, 'Orthopaedics', 'New', 55, 'Completed', 250),
 (4, 29, 'GP', 'New', 15, 'Completed', 60),
 (5, 67, 'GP', 'Follow-up', 35, 'Cancelled', 0),
 (6, 52, 'Dermatology', 'New', 20, 'Completed', 140),
 (7, 41, 'Orthopaedics', 'Follow-up', 70, 'Completed', 200),
 (8, 36, 'GP', 'Follow-up', 10, 'Completed', 50),
 (9, 73, 'Cardiology', 'New', 65, 'No-show', 0),
 (10, 24, 'Dermatology', 'Follow-up', 30, 'Completed', 90),
 (11, 61, 'Orthopaedics', 'New', 45, 'Cancelled', 0),
 (12, 50, 'GP', 'New', 25, 'Completed', 80);

