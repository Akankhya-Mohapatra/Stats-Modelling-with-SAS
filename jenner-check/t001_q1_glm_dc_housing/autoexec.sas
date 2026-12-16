/* cap input rows for the captured run */
options obs=100;
/* stand-in rows for the Kaggle DC residential properties table the script reads */
libname final ".";
data final.Q1;
length ASSESSMENT_NBHD $12 CNDTN $10;
do i=1 to 80;
  k=mod(i,4);
  if k=0 then ASSESSMENT_NBHD="Kalorama"; else if k=1 then ASSESSMENT_NBHD="Brookland"; else if k=2 then ASSESSMENT_NBHD="Wakefield"; else ASSESSMENT_NBHD="Berkley";
  j=mod(i,3);
  if j=0 then CNDTN="Average"; else if j=1 then CNDTN="Good"; else CNDTN="Fair";
  ROOMS=4+mod(i*7,6); BEDRM=1+mod(i*5,4); BATHRM=1+mod(i*3,3);
  AYB=1900+mod(i*13,90); EYB=AYB+10+mod(i*11,30);
  STORIES=1+mod(i,3); KITCHENS=1+(mod(i,9)=0); FIREPLACES=mod(i*3,3);
  LANDAREA=1500+mod(i*137,3000); SQUARE=900+mod(i*91,2500);
  PRICE=round(80000+SQUARE*150+ROOMS*5000+k*30000+(j=1)*20000+mod(i*7919,40000));
  output;
end;
drop i j k;
run;
