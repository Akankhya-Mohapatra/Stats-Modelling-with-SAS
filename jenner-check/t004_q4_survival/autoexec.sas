/* cap input rows for the captured run */
options obs=100;
/* stand-in rows with the methadone-clinic columns the script reads */
libname final ".";
data final.Q4;
do i=1 to 90;
  Days_survival=30+mod(i*47,700);
  Status=(mod(i,3)>0);
  dose=40+mod(i*7,50);
  clinic=1+mod(i,2);
  prison=mod(i*5,2);
  output;
end;
drop i;
run;
