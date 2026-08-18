/* Mock np_summary data standing in for pg1.np_summary
   (columns match the fields the original explo_print_means_freq.sas reads:
   Reg, Type, ParkName, DayVisits, TentCampers, RVCampers). */
data np_summary;
    length Reg $2 Type $4 ParkName $20;
    input Reg $ Type $ ParkName $ DayVisits TentCampers RVCampers;
    datalines;
MW NP   Isle_Royale     15234   842   210
SE NP   Everglades       98211  1560   980
IM NP   Zion            412000  3200  2100
PW NP   Olympic          58230  1890   740
AK NP   Denali           12034   410    88
NE NP   Acadia          220345  2740  1600
MW NM   Effigy_Mounds     8210   120    35
SE NM   Fort_Matanzas     3120    40    12
IM NP   Grand_Canyon    602345  4100  2900
PW NP   Mount_Rainier   134500  2010  1100
;

proc print data=np_summary (obs=20);
var Reg Type ParkName DayVisits TentCampers RVCampers;
run;

/* data with ;  obs with bracket */

proc means data=np_summary;
var  DayVisits TentCampers RVCampers;
run;



proc univariate data=np_summary;
var  DayVisits TentCampers RVCampers;
run;



proc freq data=np_summary;
tables  Reg Type;
run;

/* freq and tables are duo */
