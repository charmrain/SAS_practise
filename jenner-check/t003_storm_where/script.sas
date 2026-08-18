/* Mock storm_summary data standing in for pg1.storm_summary
   (columns match the fields the original whereclause.sas reads:
   Name, Basin, Type, MinPressure, MaxWindMPH). */
data storm_summary;
    length Name $12 Basin $2 Type $12;
    input Name $ Basin $ Type $ MinPressure MaxWindMPH;
    datalines;
Zelda      AL Hurricane   955 120
Yolanda    EP TropStorm   995  60
Wanda      AL Hurricane   940 140
Zack       WP TypHoon     920 155
Andrea     AL TropStorm  1000  50
Bertha     AL Hurricane   970 100
Zeta       AL Hurricane   980  95
Cyrus      EP Hurricane   960 110
;

***********************************************************;
*  Activity 3.02                                          *;
*    1) Uncomment each WHERE statement one at a time and  *;
*       run the step to observe the rows that are         *;
*       included in the results.                          *;
*    2) Comment all previous WHERE statements. Add a new  *;
*       WHERE statement to print storms that begin with   *;
*       Z. How many storms are included in the results?   *;
***********************************************************;

proc print data=storm_summary;
 	*where MinPressure is missing; /*same as MinPressure = . */
	*where Type is not missing; /*same as Type ne " "*/
	*where MaxWindMPH between 150 and 155;
	*where Basin like "_I";
	where Name like "Z%";
run;
