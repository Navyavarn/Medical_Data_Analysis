use project_medical_data_history;

show tables; 

select * from admissions;
select * from doctors;
select * from patients;
select * from province_names; 

select *
from patients as p
inner join admissions as a 
on p.patient_id = a.patient_id
inner join doctors as d 
on d.doctor_id=a.attending_doctor_id
inner join province_names as pro 
on pro.province_id = p.province_id;


## 1. Show first name, last name, and gender of patients who's gender is 'M'
select first_name, last_name, gender 
from patients
where gender="M";

## 2. Show first name and last name of patients who does not have allergies.
select first_name,last_name 
from patients 
where allergies is null;

## 3 Show first name of patients that start with the letter 'C'
select first_name 
from patients 
where first_name like 'C%';

## 4. Show first name and last name of patients that weight within the range of 100 to 120 (inclusive) 
select first_name,last_name,weight
from patients 
where weight between 100 and 200;

## 5. Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA'
select first_name,last_name,
ifnull(allergies,'NKA') as allergies 
from patients;

##6 Show first name and last name concatenated into one column to show their full name.
select 
concat(first_name,' ',last_name) as full_name 
from patients; 

##7 Show first name, last name, and the full province name of each patient. 
select first_name,last_name,province_name
from patients as p 
inner join province_names as pro 
on pro.province_id=p.province_id;

## 8 Show how many patients have a birth_date with 2010 as the birth year. 
select * from patients;
select count(*) as patients_count 
from patients
where year(birth_date)="2010" ; 

## 9. Show the first_name, last_name, and height of the patient with the greatest height. 
select first_name,last_name,height
from patients 
order by height desc 
limit 1;

## 10. Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000 
select * 
from patients 
where patient_id in (1,45,534,879,1000); 

## 11 Show the total number of admissions
select * from admissions; 
select count(*) as total_admissions 
from admissions;

## 12. Show all the columns from admissions where the patient was admitted and discharged on the same day. 
select * 
from admissions
where admission_date = discharge_date; 

/*
 select count(*) as same_day_count
from admissions
where admission_date = discharge_date;
*/ 

## 13. Show the total number of admissions for patient_id 579.
select count( * ) as total_admissions
from admissions 
where patient_id="579";

## 14. Based on the cities that our patients live in, show unique cities that are in province_id 'NS'? 
select * from patients; 
select distinct city ,province_id 
from patients 
where province_id="NS"; 

## 15. Write a query to find the first_name, last name and birth date of patients who have height more than 160 and weight more than 70
select first_name,last_name,birth_date 
from patients 
where height > 160 and weight >70;

## 16. Show unique birth years from patients and order them by ascending. 
select distinct year(birth_date) as birth_year
from patients 
order by birth_year asc;

 /*
 17. Show unique first names from the patients table which only occurs once in the list.
  For example, if two or more people are named 'John' in the first_name column then don't include their name in the output list.
  If only 1 person is named 'Leo' then include them in the output.
  Tip: HAVING clause was added to SQL because the WHERE keyword cannot be used with aggregate functions.
  */
  select first_name 
  from patients 
  group by first_name 
  having count(first_name)=1;  
  
  ##18. Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.
  select patient_id , first_name 
  from patients 
  where first_name like 's%s'
  and length(first_name)>=6;
  
  ## 19. Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.   Primary diagnosis is stored in the admissions table
 select p.first_name,
 p.last_name,
 p.patient_id
 from patients as p 
 inner join admissions as a 
 on p.patient_id= a.patient_id 
 where a.diagnosis = 'Dementia';
 
 ## 20. Display every patient's first_name. Order the list by the length of each name and then by alphbetically.
 select 
 first_name , length(first_name) as len_name 
 from patients 
 order by length(first_name) asc , first_name asc;

## 21. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row. 
select 
count( case when gender="M" then 1 end) as male_count ,
count( case when gender = "F" then 1 end ) as female_count
from patients; 

##23. Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.
select * from patients;
select patient_id,diagnosis ,count(*) as times_admited
from admissions 
group by  patient_id,diagnosis
having count(*) >1;

##24. Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.
select city ,count(*) as patients_in_city 
from patients 
group by city
order by  patients_in_city  desc , city asc ;
 
 ##25. Show first name, last name and role of every person that is either patient or doctor.    The roles are either "Patient" or "Doctor"
select * from patients ; 
select * from doctors ; 
select first_name ,last_name , "patient" as role 
from patients 
union 
select first_name,last_name,"Doctor" as role 
from doctors ;

## 26. Show all allergies ordered by popularity. Remove NULL values from query.
select allergies , count(*) as popularity 
from patients 
where allergies is not null
group by allergies
order by popularity desc;

## 27. Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date. 
select first_name ,last_name,birth_date 
from patients 
where year(birth_date) =1970
order by birth_date asc;

