/* Mock storm_summary / storm_basincodes standing in for
   pg1.storm_summary / pg1.storm_basincodes (columns match what the
   original inner-join query in assignment_explo.sas reads:
   Season, Name, Basin, MaxWindMPH / Basin, BasinName). */
data storm_summary;
    length Name $12 Basin $2;
    input Season Name $ Basin $ MaxWindMPH;
    datalines;
2016 Zelda    AL 120
2015 Yolanda  EP  60
2016 Wanda    AL 140
2017 Zack     WP 155
2015 Andrea   AL  50
2016 Bertha   AL 100
2017 Zeta     SP  95
2015 Cyrus    EP 110
;

data storm_basincodes;
    length Basin $2 BasinName $24;
    input Basin $ BasinName $ 4-27;
    datalines;
AL Atlantic
EP Eastern Pacific
WP Western Pacific
SP South Pacific
;

/* inner join example */

proc sql;
    select Season, Name, s.Basin, b.BasinName, MaxWindMPH 
        from storm_summary as s  inner join  storm_basincodes as b
            on  s.Basin = b.Basin
        order by Season desc, s.Name;
    quit;
