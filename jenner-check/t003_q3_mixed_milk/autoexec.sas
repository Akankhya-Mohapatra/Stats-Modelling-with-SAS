/* cap input rows for the captured run */
options obs=100;
/* stand-in rows: cows measured weekly, three diets */
libname final ".";
data final.Q3;
do cow=1 to 12;
  diet=1+mod(cow,3);
  do week=1 to 6;
    protein=3.2+0.1*diet-0.03*week+0.08*mod(cow*7,5)+0.06*sin(cow*week*1.7)+0.04*cos(cow*3.1+week);
    output;
  end;
end;
run;
/* the weekcat copy that the original script builds earlier on */
data temp;
set final.Q3;
weekcat=week;
run;
