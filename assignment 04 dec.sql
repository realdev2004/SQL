use college_db;
show tables;
-- 1. Display the first name and percentage of students whose percentage is above the average percentage.
select first_name , percentage from students where percentage > (select avg(percentage) from students);
-- 2. Display the first name and percentage of the student with the highest percentage.
select first_name , percentage from students where percentage =(select max(percentage) from students);
-- 3. Display the first name and department of students who are in the same department as Parvathy.
SELECT first_name, department FROM students WHERE department IN (SELECT department FROM students WHERE first_name = 'Parvathy');
-- 4. Display the enrollment ID and marks of enrollments with marks above the average marks of all enrollments.
select enrollment_id, marks from enrollments where marks > (select avg(marks) from enrollments);
-- 5. Display the course name and credits of courses that have more credits than the average credits.
select course_name, credits from courses where credits > (select avg(credits) from courses);
-- 6. Display the departments whose average percentage is above the average percentage of all students.
select department from students group by department having avg(percentage) > (select avg(percentage) from students);