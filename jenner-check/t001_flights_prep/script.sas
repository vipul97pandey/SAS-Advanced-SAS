libname cs '.';

proc import datafile='flights.csv' out=flights dbms=csv replace;
guessingrows=10000;
run;

/*Preparing the data*/
proc means data=FLIGHTS nmiss n;/*Number of missing values in numeric variable*/
run;

/*Calculating Missing Value in Each Variable*/
proc format;
value $missfmt ' '='Missing' other='Not Missing';
value  missfmt  . ='Missing' other='Not Missing';
run;
 
/*Apply format for the duration of this PROC */
proc freq data=flights; 
format _CHAR_ $missfmt.;
tables _CHAR_ / missing missprint nocum nopercent;
format _NUMERIC_ missfmt.;
tables _NUMERIC_ / missing missprint nocum nopercent;
run;

/*Deleting the observations consisting of missing values in 3 variables*/
data flights;
set flights;
if tailnum=" " then delete;
if arr_time="." then delete;
if dep_time="." then delete;
run;

run;

/*Changing the time variables*/
data flights;
set flights;
finaldep_time=compbl((substr((put(dep_time,z4.)),1,2))||":"||(substr((put(dep_time,z4.)),3,2)));
finalsched_dep_time=compbl((substr((put(sched_dep_time,z4.)),1,2))||":"||(substr((put(sched_dep_time,z4.)),3,2)));
finalarr_time=compbl((substr((put(arr_time,z4.)),1,2))||":"||(substr((put(arr_time,z4.)),3,2)));
finalsched_arr_time=compbl((substr((put(sched_arr_time,z4.)),1,2))||":"||(substr((put(sched_arr_time,z4.)),3,2)));
run;

data flights;
set flights;
finaldep_time1=input(finaldep_time,time5.);
finalsched_dep_time1=input(finalsched_dep_time,time5.);
finalarr_time1=input(finalarr_time,time5.);
finalsched_arr_time1=input(finalsched_arr_time,time5.);
flight1=put(flight,best12.);
format finaldep_time1 timeAMPM8. finalsched_dep_time1 timeAMPM8. finalarr_time1 timeAMPM8. finalsched_arr_time1 timeAMPM8.;
run;

data flights;
set flights;
drop finalsched_dep_time finaldep_time finalarr_time finalsched_arr_time dep_time arr_time sched_dep_time sched_arr_time flight;
rename finaldep_time1=dep_time finalsched_dep_time1=sched_dep_time finalarr_time1=arr_time finalsched_arr_time1=sched_arr_time flight1=flight;
run;


