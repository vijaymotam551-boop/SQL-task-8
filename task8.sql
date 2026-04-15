course VARCHAR(50)
);

INSERT INTO students (name,course) VALUES
('Ram','Python'),
('John','Java'),
('Sara','React'),
('Ravi','SQL');

select * from students;

SET autocommit = 0;

DELETE FROM students
WHERE id = 2;

SELECT * FROM students;

ROLLBACK;


-- Task 3 — COMMIT Example

DELETE FROM students
WHERE id = 3;

COMMIT;

select*from students;

rollback;

select *from students;

-- 🧠 Task 4 — DELETE Without WHERE
-- Run this query.

DELETE FROM students;

select * from students;

ROLLBACK;


-- 🧠 Task 5 — TRUNCATE
-- Run this query.

TRUNCATE TABLE students;

SELECT * FROM students;

ROLLBACK;


-- 🧠 Task 6 — DROP Table
-- Run this query.

DROP TABLE students;

SELECT * FROM students;

-- 🧠 Task 7 — Identify the Command
-- Tell students to identify which command should be used.

-- Scenario 1
-- You want to delete one student record.
-- Which command?
delete from students 
where id=2;

-- Scenario 2
-- You want to delete all rows but keep the table.
-- Which command?
truncate table students;

-- Scenario 3
-- You want to remove the entire table from the database.
-- Which command?
drop table students;

-- Scenario 4
-- You want to cancel database changes before saving.
-- Which command?
rollback;

-- Scenario 5
-- You want to save all changes permanently.
-- Which command?
commit;
