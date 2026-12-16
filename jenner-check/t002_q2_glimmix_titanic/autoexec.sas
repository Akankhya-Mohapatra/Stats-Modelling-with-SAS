/* cap input rows for the captured run */
options obs=100;
/* stand-in rows with the Titanic columns the script reads */
libname final ".";
data final.q2;
length sex $6 embarked $1;
do i=1 to 90;
  if mod(i,2)=0 then sex="female"; else sex="male";
  k=mod(i,3); if k=0 then embarked="C"; else if k=1 then embarked="S"; else embarked="Q";
  pclass=1+mod(i*7,3);
  age=18+mod(i*11,45); fare=7+mod(i*13,80)+(pclass=1)*30;
  SibSp=0; Parch=0;
  survived = (mod(i*i+3*i,7) < 2 + 2*(sex="female") + (pclass=1));
  if mod(i,10)=0 then SibSp=1;
  output;
end;
drop i k;
run;
