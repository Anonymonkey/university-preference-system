Create table universities(
university_id serial NOT NULL,
university_name varchar(50),
city varchar(20),
university_email varchar(50),
address varchar(50),
year_of_foundation int,
university_type varchar(7),
CONSTRAINT pk_universityid PRIMARY KEY (university_id));

Create table faculties(
university_id int NOT NULL,
faculty_id serial NOT NULL,
faculty_name varchar(50),
faculty_email varchar(50),
CONSTRAINT pk_facultyid PRIMARY KEY (faculty_id),
CONSTRAINT key_for_university_id FOREIGN KEY(university_id)
REFERENCES universities(university_id) match simple
ON UPDATE CASCADE ON DELETE CASCADE);

Create table departments(
faculty_id int NOT NULL,
department_id serial NOT NULL,
department_name varchar(50),
department_email varchar(50),
language varchar(50),
education_type varchar(50),
quota int,
quota_for_top_rank int,
education_period int,
min_score_in_2019 int,
min_order_in_2019 int,
CONSTRAINT pk_department PRIMARY KEY(department_id),
CONSTRAINT key_for_faculty_id FOREIGN KEY(faculty_id)
REFERENCES faculties(faculty_id) match simple
ON UPDATE CASCADE ON DELETE CASCADE
);

insert into universities(university_name, city, university_email, address, year_of_foundation,university_type)
values('Dokuz_Eylul_University', 'İzmir', 'dokuzeylul@gmail.com', 'buca_tinaztepe', 1970, 'state');
insert into universities(university_name, city, university_email, address, year_of_foundation,university_type)
values('Izmır_Yuksek_Teknoloji_Enstutusu', 'İzmir', 'iyte@gmail.com', 'urla_gülbahçe', 1992, 'state');
insert into universities(university_name, city, university_email, address, year_of_foundation,university_type)
values('Istanbul_Teknik_Universitesi', 'İstanbul', 'dokuzeylul@gmail.com', 'buca_tinaztepe', 1970, 'state');
insert into universities(university_name, city, university_email, address, year_of_foundation,university_type)
values('İzmir_Üniversitesi', 'İzmir', 'izmiruni@gmail.com', 'izmir_ksk', 1991, 'private');
insert into universities(university_name, city, university_email, address, year_of_foundation,university_type)
values('İzmir_Teknik_Üniversitesi', 'İzmir', 'izmirteknik@gmail.com', 'izmir_karşı', 1991, 'state');

insert into faculties(university_id, faculty_name, faculty_email)
values(1, 'Faculty of Engineering', 'engineering@gmail.com');
insert into faculties(university_id, faculty_name, faculty_email)
values(1, 'Medicine', 'medicine@gmail.com');
insert into faculties(university_id, faculty_name, faculty_email)
values(1, 'Faculty of Law', 'law@gmail.com');
insert into faculties(university_id, faculty_name, faculty_email)
values(4, 'Engineering', 'law@gmail.com');
insert into faculties(university_id, faculty_name, faculty_email)
values(4, 'Law', 'law@gmail.com');

insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(1, 'Computer Engineering', 'compeng@gmail.com', 'English', 'iö', 100, 80, 4, 390, 37000);
insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(1, 'Electrical Engineering', 'electeng@gmail.com', 'English', 'iö', 101, 81, 3, 391, 37002);
insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(1, 'Machine Engineering', 'maceng@gmail.com', 'English', 'iö', 102, 82, 5, 393, 37005);
insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(1, 'Doctor', 'doctor@gmail.com', 'English', 'iö', 103, 84, 7, 395, 5000);
insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(3, 'hakim', 'hakim@gmail.com', 'English', 'iö', 103, 84, 7, 395, 5000);
insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(3, 'savcı', 'savcı@gmail.com', 'English', 'iö', 103, 84, 7, 395, 5000);
insert into departments(faculty_id, department_name, department_email, language, education_type, quota, quota_for_top_rank, education_period, min_score_in_2019, min_order_in_2019)
values(3, 'avukat', 'avukat@gmail.com', 'English', 'iö', 103, 84, 7, 395, 5000);
--querry 1 +
select u.* from universities u where lower(substr(u.city,1,1)) in ('i') AND u.year_of_foundation>1990;
--querry 2
select u.* from universities u INNER JOIN faculties f ON u.university_id=f.university_id where f.faculty_name in ('Medicine')
intersect
select u.* from universities u INNER JOIN faculties f ON u.university_id=f.university_id where f.faculty_name in ('Engineering');
--querry 3
select count(f) from faculties f INNER JOIN universities u ON u.university_id=f.university_id where u.university_type in('state')
union
select count(f) from faculties f INNER JOIN universities u ON u.university_id=f.university_id where u.university_type in('private') ;
--querry 4
select d.* from departments d where lower(d.department_name) LIKE '%engineering%' intersect select d.* from departments d where d.education_type='iö';
--querry 5
select * from departments order by departments.education_period desc limit 5
select * from departments order by departments.min_score_in_2019 desc limit 5
--querry 6
--querry 7
--querry 8
update faculties as f set university_id=5 where faculty_id=1
select * from departments
--querry 9
update departments SET education_period=education_period+1
where departments."faculty_id"=3
select * from departments
--querry 10
delete from faculties
where university_id=4
select * from faculties