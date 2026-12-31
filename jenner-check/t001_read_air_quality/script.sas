libname covid19 ".";

     /**********************************************************************
     *   PRODUCT:   SAS
     *   VERSION:   9.4
     *   CREATOR:   External File Interface
     *   DATE:      09MAR20
     *   DESC:      Generated SAS Datastep Code
     *   TEMPLATE SOURCE:  (None Specified.)
     ***********************************************************************/
      data WORK.air_quality    ;
       %let _EFIERR_ = 0; /* set the ERROR detection macro variable */
       infile datalines delimiter='09'x MISSOVER DSD lrecl=32767 ;
          informat VAR1 best32. ;
          informat VAR2 $18. ;
          informat VAR3 best32. ;
          informat VAR4 best32. ;
          format VAR1 best12. ;
          format VAR2 $18. ;
          format VAR3 best12. ;
          format VAR4 best12. ;
       input
                   VAR1
                   VAR2 $
                   VAR3
                   VAR4
       ;
       if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
datalines;
1	Afghanistan	93.45	168.83
2	Myanmar	92.54	168.16
3	Mongolia	92.45	170.05
4	Ghana	89.2	160
5	Lebanon	88.37	157.8
6	Nigeria	87.63	156.63
7	Vietnam	86.47	154.89
8	Monaco	86.33	157.83
9	Bangladesh	86.21	154.51
10	Egypt	85.65	152.79
11	Nepal	84.77	150.98
12	Peru	84.13	150.32
13	China	80.77	146.39
14	North Macedonia	80.23	146.17
15	Cambodia	79.5	140.79
16	Ethiopia	79.19	139.57
17	India	78.87	139.31
18	Iraq	78.83	139.07
19	Azerbaijan	78.12	137.71
20	Dominican Republic	77.9	137.15
;
run;

data covid19.air_quality;
 set air_quality;
run;

proc print data=covid19.air_quality;
run;
