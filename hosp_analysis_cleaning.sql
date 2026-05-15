select *
from kagglev2_may km 

select km.patientid 
from kagglev2_may km 

-----check for nulls
select 
	sum(case when km.patientid is null then 1 else 0 end ) as null_patient,
	sum(case when km.age is null then 1 else 0 end) as null_age,
	sum(case when km.neighbourhood is null then 1 else 0 end) as null_neighbourhood,
	sum(case when km.gender is null then 1 else 0 end) as null_gender,
	sum(case when km.`No-show` is null then 1 else 0 end) as null_noShow
from kagglev2_may km 

-----Check age range
select min(km.age), MAX(km.age), round(AVG(km.age ),2)
from kagglev2_may km 

-----find negative ages
select *
from kagglev2_may km 
where km.age < 0

----delete invalid age row
delete
from kagglev2_may km 
where km.age < 0

----check for unrealistic high age values
select *
from kagglev2_may km 
where km.age >100

-----check for date format
select km.scheduledday , km.appointmentday 
from kagglev2_may km 
limit 10

---adding clean date columns
alter table kagglev2_may add column scheduledDate date 

alter table kagglev2_may add column appointmentDate date 

-----covert archar to date
update kagglev2_may km 
set scheduledDate = str_to_date(SUBSTRING(km.scheduledday,1,10),'%Y-%m-%d')

update kagglev2_may km 
set appointmentDate = str_to_date(SUBSTRING(km.appointmentday,1,10),'%Y-%m-%d')

---confirm for update
select scheduledDate, appointmentDate
from kagglev2_may km 

---
select COUNT(*) 
from kagglev2_may km 
where appointmentDate < scheduledDate

select km.patientid, scheduledDate, appointmentDate
from kagglev2_may km 
where appointmentDate < scheduledDate

delete 
from kagglev2_may 
where appointmentDate < scheduledDate

select COUNT(*) 
from kagglev2_may km 

select distinct km.handcap , count(*) as count
from kagglev2_may km 
group by handcap 


alter table kagglev2_may add column HasDisability int

--convert to binary
update kagglev2_may 
set HasDisability = case when handcap>0 then 1 else 0 end

alter table kagglev2_may add column NoShow varchar(50)
alter table kagglev2_may add column NoShowFlag int


update kagglev2_may km  set NoShow = km.`No-show` 

update kagglev2_may km set NoShowFlag = case when km.`No-Show`='Yes' then 1 else 0 end 

select NoShow, NoShowFlag, count(*)
from kagglev2_may km 
group by noshow , noshowflag 

alter table kagglev2_may  add column DaysAhead int

update kagglev2_may km  set DaysAhead = DATEDIFF(km.appointmentDate , km.scheduledDate )

alter table kagglev2_may add column  WaitCategory varchar(50)

update kagglev2_may km set WaitCategory= case when DaysAhead = 0 then 'Same Day'
						when DaysAhead between 1 and 7 then 'Within Week'
						when DaysAhead between 8 and 30 then 'Within Month'
						else 'Over Month'
					end

alter table kagglev2_may add column AppointmentDOW varchar(50)

update kagglev2_may km set AppointmentDOW = DAYNAME(km.appointmentDate)

alter table kagglev2_may add column AgeGroup varchar(30)

update kagglev2_may km set AgeGroup = case when age between 0 and 12 then 'Child'
											when age between 13 and 17 then 'Teen'
											when age between 18 and 35 then 'Young Adult'
											when age between 36 and 60 then 'Adult'
										else 'Senior'
									end

