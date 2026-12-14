-- Таблица: staff_attendance (посещаемость сотрудников)
-- Зависит от: teachers
CREATE TABLE staff_attendance (
    id         INT NOT NULL AUTO_INCREMENT COMMENT 'Идентификатор записи',
    teacher_id INT NOT NULL COMMENT 'Сотрудник (teachers.id)',
    `date`     DATE NOT NULL COMMENT 'Дата',
    status     ENUM('present', 'absent', 'vacation', 'sick') NOT NULL COMMENT 'Статус посещения',
    PRIMARY KEY (id),
    UNIQUE KEY uq_staff_attendance_teacher_date (teacher_id, `date`),
    CONSTRAINT fk_staff_attendance_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers (id)
        ON UPDATE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COMMENT = 'Посещаемость сотрудников';
