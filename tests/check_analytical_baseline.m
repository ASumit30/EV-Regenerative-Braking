% Analytical reference checks; does not execute Simulink.
E = 0.5*1500*20^2;
F = (60000-40000)^2/(2*1500*2^2);
R = 0.85*(E-F);
assert(abs(R-226666.666666667)<1e-5);
assert(abs(100*R/E-75.5555555556)<1e-6);
fprintf('Analytical reference checks passed.\n');
