LIBNAME CS '.';

/*Importing the files*/

PROC IMPORT DATAFILE='POS_Q1.csv' out=POS_Q1 dbms=csv replace;
guessingrows=5000;
run;
PROC IMPORT DATAFILE='POS_Q2.csv' out=POS_Q2 dbms=csv replace;
guessingrows=5000;
run;
PROC IMPORT DATAFILE='POS_Q3.csv' out=POS_Q3 dbms=csv replace;
guessingrows=5000;
run;
PROC IMPORT DATAFILE='POS_Q4.csv' out=POS_Q4 dbms=csv replace;
guessingrows=5000;
run;
PROC IMPORT DATAFILE='Laptops.csv' out=Laptops dbms=csv replace;
guessingrows=5000;
run;
PROC IMPORT DATAFILE='London_postal_codes.csv' out=London_postal_codes dbms=csv replace;
guessingrows=5000;
run;
PROC IMPORT DATAFILE='Store_Locations.csv' out=Store_Locations dbms=csv replace;
guessingrows=5000;
run;

/*Appending the datasets together for all quarters*/
PROC APPEND BASE=POS_Q1 DATA=POS_Q4 ;
RUN;

/*Deleting observations where the date variable is missing*/
DATA POS;
SET POS_Q1;
IF date="." then delete;
run;
