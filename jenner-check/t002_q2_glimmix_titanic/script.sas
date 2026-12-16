proc glimmix data=final.q2 (where=(SibSp=0 AND Parch=0));
class sex (ref="male") embarked (ref="C") pclass(ref="3");
model survived(ref="0") = pclass sex age fare Embarked / dist=binary link=logit solution;
lsmeans sex/pdiff=all cl;
run;
