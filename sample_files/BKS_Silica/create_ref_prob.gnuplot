#
total_atoms=1e3;
bins=1000;
norm=0.012;
Emin=-7*total_atoms;
Emax=-5*total_atoms;
delx=(Emax-Emin)/bins;
#
#sigma=0.4*total_atoms;
#f(x)=norm*exp(-((x-Emin)/(sqrt(2.0)*sigma))**10)
norm=0.031;
E0=-5448.5;
sigma=50;
f(x)=norm*exp(-((x-E0)/(sqrt(2.0)*sigma))**2)
#
set print 'ref_prob.dat';
print "bins  ", bins; 
do for [i=1:bins]{
print (i-1)*delx+Emin, f(i*delx+Emin);
}
unset print;
