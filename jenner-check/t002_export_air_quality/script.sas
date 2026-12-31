data WORK.AIR_QUALITY;
 infile datalines dsd;
 length VAR1 8 VAR2 $18 VAR3 8 VAR4 8;
 input VAR1 VAR2 $ VAR3 VAR4;
datalines;
1,Afghanistan,93.45,168.83
2,Myanmar,92.54,168.16
3,Mongolia,92.45,170.05
4,Ghana,89.2,160
5,Lebanon,88.37,157.8
6,Nigeria,87.63,156.63
7,Vietnam,86.47,154.89
8,Monaco,86.33,157.83
9,Bangladesh,86.21,154.51
10,Egypt,85.65,152.79
11,Nepal,84.77,150.98
12,Peru,84.13,150.32
13,China,80.77,146.39
14,North Macedonia,80.23,146.17
15,Cambodia,79.5,140.79
16,Ethiopia,79.19,139.57
17,India,78.87,139.31
18,Iraq,78.83,139.07
19,Azerbaijan,78.12,137.71
20,Dominican Republic,77.9,137.15
;
run;

PROC EXPORT DATA= WORK.AIR_QUALITY 
            OUTFILE= "air_quality_exported_from_sas.csv" 
            DBMS=CSV REPLACE;
     PUTNAMES=YES;
RUN;

data _null_;
 infile "air_quality_exported_from_sas.csv";
 input;
 put _infile_;
run;
