CREATE TABLE staff_attendance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id INT NOT NULL,
    `date` DATE NOT NULL,
    status ENUM('present', 'absent', 'vacation', 'sick') NOT NULL,

    UNIQUE KEY uq_staff_attendance_teacher_date (teacher_id, `date`),

    CONSTRAINT fk_staff_attendance_teachers
        FOREIGN KEY (teacher_id)
        REFERENCES teachers(id)
        ON UPDATE CASCADE
) ENGINE=InnoDB;
