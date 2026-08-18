/* Mock storm_summary data standing in for pg1.storm_summary
   (columns match the fields the original d_quotation_macro.sas reads:
   Basin, Type, MaxWindMPH, MinPressure). */
data storm_summary;
    length Basin $2 Type $12;
    input Basin $ Type $ MaxWindMPH MinPressure;
    datalines;
SP Hurricane  120 955
SP TropStorm   60 995
AL Hurricane  140 940
WP TypHoon    155 920
SP TropStorm   50 1000
AL Hurricane  100 970
SP Hurricane   95 980
EP Hurricane  110 960
;

***********************************************************;
*  Activity 3.03                                          *;
*    1) Change the value in the %LET statement from NA to *;
*       SP.                                               *;
*    2) Run the program and carefully read the log.       *;
*       Which procedure did not produce a report?         *;
*       What is different about the WHERE statement in    *;
*       that step?                                        *;
***********************************************************;

%let BasinCode=SP;

proc means data=storm_summary;
	where Basin="&BasinCode";
	var MaxWindMPH MinPressure;
run;

proc freq data=storm_summary;
	where Basin="&BasinCode";
	tables Type;
run;

proc print data=storm_summary(obs=30);
	where Basin="&BasinCode";
/* 	tables Type; */
run;
