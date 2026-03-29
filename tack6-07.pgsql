--створення бази даних
CREATE DATABASE students_db;
-- створення таблиці STUDENTS(id, first_name, last_name, birthday, phone_number, group, avg_mark, gender, entered_at, department)
CREATE TABLE students (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(64) NOT NULL,
  last_name VARCHAR(64) NOT NULL,
  birthday DATE CHECK(birthday <= current_DATE),
  phone_number VARCHAR(20) UNIQUE,
  "group" VARCHAR(20) NOT NULL,
  avg_mark NUMERIC(3,2) CHECK (avg_mark >= 0 AND avg_mark <= 5),
  gender VARCHAR(10) CHECK(gender IN ('male','female')),
  entered_at INT CHECK(entered_at >= 2000),
  department VARCHAR(100) DEFAULT ''
);

--заповнення таблиці
INSERT INTO students (first_name, last_name, birthday, phone_number, "group", avg_mark, gender, entered_at, department)
VALUES
('Alex1', 'Onix1', '2002-05-10', '380501234561', 'IPZ-21',4.9, 'female', 2023, 'Інформатика'),
('Alex2', 'Onix2', '2002-05-10', '380501234562', 'IPZ-21',4.4, 'female', 2023, 'Інформатика'),
('Alex3', 'Onix3', '2002-05-10', '380501234563', 'IPZ-23',4.2, 'male', 2023, 'Інформатика');



INSERT INTO students (first_name, last_name, birthday, phone_number, "group", avg_mark, gender, entered_at, department)
VALUES
('Alex4', 'Onix4', '2002-05-10', '380501234564', 'IPZ-21',4.9, 'female', 2023, 'Інформатика'),
('Alex5', 'Onix5', '2002-05-10', '380501234565', 'IPZ-21',4.4, 'female', 2023, 'Інформатика'),
('Alex6', 'Onix6', '2002-05-10', '380501234566', 'IPZ-23',4.2, 'male', 2023, 'Інформатика'),
('Alex7', 'Onix7', '2002-05-10', '380501234567', 'IPZ-21',4.9, 'female', 2023, 'Інформатика'),
('Alex8', 'Onix8', '2002-05-10', '380501234568', 'IPZ-21',4.4, 'female', 2023, 'Інформатика'),
('Alex9', 'Onix9', '2002-05-10', '380501234569', 'IPZ-23',4.2, 'male', 2023, 'Інформатика');


--Отримати інформацію про студентів (ім'я+прізвище *через пробіл, дата народження) у порядку від найстаршого до наймолодшого.
SELECT first_name || ' ' || last_name AS full_name, birthday
FROM students
ORDER BY birthday ASC;
--Отримати список шифрів груп, що не повторюються.
SELECT DISTINCT "group"
FROM students;
--Отримати рейтинговий список студентів (ім'я (*або ініціал)+прізвище, середній бал): спочатку студентів із найвищим середнім балом, наприкінці з найменшим.
SELECT SUBSTRING(first_name FROM 1 FOR 1) || '. ' || last_name AS shot_name, avg_mark
FROM students
ORDER BY avg_mark DESC;
--Отримати другу сторінку списку студентів під час перегляду по 6 студентів на сторінці.
SELECT first_name || ' ' || last_name AS full_name
FROM students
LIMIT 6 OFFSET 6;

--Отримати список 3-х найуспішніших студентів (ім'я, прізвище, середній бал, група).
SELECT first_name, first_name, avg_mark, "group"
FROM students
ORDER BY avg_mark DESC
LIMIT 3;
--* Отримати максимальний середній бал серед усіх студентів.
SELECT MAX(avg_mark) AS max_avg_mark
FROM students;
--* Отримати інфо про студентів (ініціал+прізвище, номер телефону), де номер телефону буде частково прихований та представлений у форматі: +38012******* (тобто видно код оператора, але не сам номер).
SELECT SUBSTRING(first_name FROM 1 FOR 1) || ' ' || last_name AS shot_name, '+380' || SUBSTRING(phone_number FROM 4 FOR 2) || '*******' AS hidden_phone
FROM students;
--Відобразити студентів на ім'я Anton та прізвище Antonov.
--1/зберегти
CREATE TABLE students_backup AS SELECT * FROM students;
--2/ Додано нових студентів
INSERT INTO students (first_name, last_name, birthday, phone_number, "group", avg_mark, gender, entered_at, department)
VALUES 
    ('Anton', 'Antonov', '2006-01-01', '380981234564', 'IPZ-21', 4.5, 'male', 2018, 'Інформатика'),
    ('Микола', 'Onix5', '2007-01-01', '380981234565', 'IPZ-21', 4.2, 'male', 2018, 'Інформатика'),
    ('Микола', 'Onix6', '2008-01-01', '380981234566', 'IPZ-23', 4.7, 'male', 2018, 'Інформатика');

SELECT *
FROM students
WHERE first_name = 'Anton'
AND last_name = 'Antonov';

--Відобразити студентів, які народилися в період із 2005 по 2008 рік.
SELECT first_name || ' ' || last_name AS shot_name, birthday
FROM students
WHERE birthday BETWEEN '2005-01-01' AND '2008-12-31';

--Відобразити студентів на ім'я Mykola із середніми балами більше 4.5.
SELECT first_name, avg_mark
FROM students
WHERE first_name='Микола'
AND avg_mark > 4.5;

--Відобразити кількість студентів, які навчаються у кожній групі.
SELECT "group", COUNT(*) AS students_count
FROM students
GROUP BY "group";

--Відобразити загальну кількість студентів, які вступили 2018 року.
SELECT COUNT(*) AS students_count
FROM students
WHERE entered_at = 2018;

--Відобразити, коли відбувся перший набір (мінімальний рік вступу).
SELECT MIN(entered_at) AS first_year
FROM students;

--*Відобразити студентів, які користуються послугами оператора Київстар. (тобто код 098 або 096 або ...)
SELECT first_name || ' ' || last_name, phone_number
FROM students
WHERE phone_number LIKE '%096%' OR phone_number LIKE '%098%';

--*Відобразити середній (середній) бал студентів жіночої статі кожного факультету. Список впорядкувати за зменшенням середнього балу. Стовпчик із середнім балом назвати avg_avg_mark.
--1/ зміна факультету, жіночих імен 
UPDATE students
SET first_name = 'Alexa' || SUBSTRING(first_name FROM 5)
WHERE gender = 'female' AND first_name LIKE 'Alex%';

UPDATE students
SET department = 'ФІПЗ'
WHERE first_name IN ('Alexa1', 'Alexa2');

--2/ перегляд
SELECT * FROM students;

SELECT department, AVG(avg_mark) AS avg_avg_mark
FROM students
WHERE gender = 'female'
GROUP BY department
ORDER BY avg_avg_mark DESC;

--*Додати до таблиці стовпець з інформацією про номер студентського білету студента (2 букви - 5 цифр 1 буква: AA-00000A). Додати дані в цей стовпець (мінімум в один рядок).

ALTER TABLE students
ADD COLUMN IF NOT EXISTS student_ticket VARCHAR(10);

UPDATE students
SET student_ticket = CASE
    WHEN "group" = 'IPZ-21' THEN 'IP-' || LPAD(id::TEXT, 5, '0') || 'A'
    WHEN "group" = 'IPZ-23' THEN 'IZ-' || LPAD(id::TEXT, 5, '0') || 'B'
    ELSE 'ST-' || LPAD(id::TEXT, 5, '0') || 'C'
END;

SELECT COUNT(*)
FROM students
WHERE student_ticket IS NULL;

SELECT id, first_name, last_name, "group", student_ticket 
FROM students 
ORDER BY id;

--Видалити інформацію про студентів, що вступили 2010 року.
DELETE FROM students
WHERE entered_at = 2010;

