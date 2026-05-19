Hospital Appointment No-Show Analysis
  Analyzed 110,521 hospital appointments in Brazil to identify why 20.19% of patients don't show up — uncovering a counterintuitive SMS finding and actionable recommendations that could recover 8,200+ appointments annually
Business Problem
	A hospital in Brazil loses 1 in 5 appointment slots to no-shows — wasting doctor time, denying care to other patients, and losing revenue. The hospital needs to understand who no-shows, why they no-show, and what interventions would actually reduce the problem.
#Dataset
	Source : https://www.kaggle.com/datasets/joniarroba/noshowappointments
	Size    : 110,521 rows · 14 columns (after cleaning)
	Domain : Healthcare Operations — Brazil 2016
#Tools Used
MySQL - Data cleaning — removed invalid ages, impossible dates, standardized columns, created 6 derived columns
Python(Pandas) - Data deduplication, exploratory analysis
Python(Seaborn) - 5 EDA charts - age distribution, SMS impact, wait time, day of week
Power BI(DAX) - 10 DAX measures, 2-page interactive dashboardPower QueryColumn type verification, conditional column creation

#Data Cleaning Summary (MySQL)
Removed 1 row with Age = -1 (invalid negative age)
Deleted rows where AppointmentDate < ScheduledDate (impossible dates)
Converted ScheduledDay and AppointmentDay from VARCHAR to DATE using STR_TO_DATE
Fixed No-show column casing issue — standardized to consistent values
Added HasDisability binary flag from Handcap column (which had values 0–4)
Added NoShowFlag (1/0) for numeric calculations
Added DaysAhead — days between scheduling and appointment using DATEDIFF
Added WaitCategory — Same Day / Within Week / Within Month / Over Month
Added AppointmentDOW — day of week using DAYNAME
Added AgeGroup — Child / Teen / Young Adult / Adult / Senior
Removed duplicate rows via Python deduplication on appointmentid

#Key Findings
Total appointments - 110,521
Total no-shows - 22,314
Overall no-show rate - 20.19%
Same-day no-show rate - 4.65%
Over-month no-show rate - 33.00%
Wait time impact - 7x higher no-show for long-wait vs same-day
Teen no-show rate - 26.6% — highest age group
Senior no-show rate - 15.2% — lowest age group
No SMS no-show rate - 16.70%
SMS sent no-show rate - 27.57%
SMS makes no-shows - 65% worse
Scholarship holders no-show - 23.7% vs 19.8% non-holders
Highest risk neighbourhood - Santos Dumont — 28.92%

Strongest insight - The SMS Counterintuitive Finding: Patients who received SMS reminders no-show at 27.57% vs 16.70% for those without reminders.This does NOT mean SMS causes no-shows - it means the SMS system targets high-risk long-wait patients who would have skipped anyway.The fix is not to stop SMS but to fix the targeting logic.

#Business Recommendation
	Redirect SMS reminders exclusively to appointments scheduled 15+ days ahead - where no-show risk is 33% - instead of the current broad targeting. Simultaneously, prioritize personal call follow-ups for Teen and Young Adult patients (26.6% and 23.8% no-show rates) booked for long-wait slots.Schedule critical appointments on Thursday (19.4% no-show - lowest day) and avoid Friday (21.2% - highest). These three interventions combined could recover an estimated 8,200+ appointments annually - equivalent to adding 1 full-time doctor's worth of productive slots

#Python EDA Charts
	Age group no-show rate - Teens (26.6%) highest, Seniors (15.2%) lowest
	SMS impact bar - 27.57% vs 16.70% — counterintuitive finding
	Wait time bar - Same Day 4.65% → Over Month 33%
	Day of week bar - Friday highest (21.2%), Thursday lowest (19.4%)
#DAX Measures Built
Total Appointments, Total No-Shows, No-Show Rate %, Attended Count, SMS Sent Count, SMS Sent %, Same Day No-Show Rate, Over Month No-Show Rate, SMS No-Show Rate, No SMS No-Show Rate
#Skills Demonstrated
MySQL, T-SQL, Data Cleaning, Window Functions, CTEs, Python, Pandas, Seaborn, Power BI, DAX, Power Query, Healthcare Analytics
