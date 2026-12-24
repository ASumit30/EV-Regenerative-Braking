% Team Asaksham - preliminary regenerative braking baseline
% Run in MATLAB with Simulink installed.
mdl = 'EV_Regen_Baseline_V01';
if bdIsLoaded(mdl) || exist([mdl '.slx'],'file')
    error('Model already exists. Rename or move it before running this script.');
end
load_system('simulink');
new_system(mdl);
set_param(mdl,'StopTime','15','Solver','ode45','MaxStep','0.05');
b = @(lib,n,p,varargin) add_block(['simulink/' lib],[mdl '/' n],'Position',p,varargin{:});
w = @(s,d) add_line(mdl,s,d,'autorouting','on');
b('Sources/Constant','Acceleration',[30 50 85 85],'Value','-2');
b('Continuous/Integrator','Velocity',[130 50 185 85],'InitialCondition','20','LimitOutput','on','LowerSaturationLimit','0','UpperSaturationLimit','inf');
b('Discontinuities/Saturation','Velocity Limit',[230 50 285 85],'LowerLimit','0','UpperLimit','inf');
b('Math Operations/Math Function','Velocity Squared',[350 125 410 160],'Operator','square');
b('Math Operations/Gain','Kinetic Energy',[460 125 520 160],'Gain','750');
b('Math Operations/Gain','Braking Power',[350 230 410 265],'Gain','3000');
b('Discontinuities/Saturation','Motor Limit',[470 310 530 345],'LowerLimit','0','UpperLimit','40000');
b('Math Operations/Gain','Efficiency',[590 310 650 345],'Gain','0.85');
b('Continuous/Integrator','Recovered Energy',[710 310 770 345],'InitialCondition','0');
b('Continuous/Integrator','Braking Energy',[470 230 530 265],'InitialCondition','0');
b('Math Operations/Sum','Mechanical Braking',[590 410 630 455],'Inputs','+-');
b('Math Operations/Gain','SOC Conversion',[830 410 910 445],'Gain','100/(60*3.6e6)');
b('Sources/Constant','Initial SOC',[830 480 885 515],'Value','50');
b('Math Operations/Sum','Battery SOC',[960 420 1000 465],'Inputs','++');
b('Discontinuities/Saturation','SOC Limit',[1050 420 1110 465],'LowerLimit','0','UpperLimit','100');
b('Logic and Bit Operations/Compare To Constant','Energy Available',[590 535 670 570],'relop','>','const','0');
b('Sources/Constant','Safe Denominator',[590 600 650 635],'Value','1');
b('Signal Routing/Switch','Safe Switch',[730 525 790 610],'Criteria','u2 ~= 0');
b('Math Operations/Divide','Recovery Ratio',[850 545 910 600]);
b('Math Operations/Gain','Recovery Percentage',[960 555 1020 590],'Gain','100');
scopes = {'Velocity Scope','Velocity Limit',[350 50 405 85]; 'Kinetic Energy Scope','Kinetic Energy',[590 125 645 160]; 'Braking Power Scope','Braking Power',[470 175 525 210]; 'Braking Energy Scope','Braking Energy',[590 230 645 265]; 'Regen Power Scope','Efficiency',[710 255 765 290]; 'Recovered Energy Scope','Recovered Energy',[830 310 885 345]; 'Mechanical Braking Scope','Mechanical Braking',[710 410 765 445]; 'Battery SOC Scope','SOC Limit',[1170 420 1225 455]; 'Recovery Percentage Scope','Recovery Percentage',[1080 555 1135 590]};
for k=1:size(scopes,1)
    b('Sinks/Scope',scopes{k,1},scopes{k,3});
    w([scopes{k,2} '/1'],[scopes{k,1} '/1']);
end
links = {'Acceleration','Velocity/1';'Velocity','Velocity Limit/1';'Velocity Limit','Velocity Squared/1';'Velocity Squared','Kinetic Energy/1';'Velocity Limit','Braking Power/1';'Braking Power','Motor Limit/1';'Motor Limit','Efficiency/1';'Efficiency','Recovered Energy/1';'Braking Power','Braking Energy/1';'Braking Power','Mechanical Braking/1';'Motor Limit','Mechanical Braking/2';'Recovered Energy','SOC Conversion/1';'SOC Conversion','Battery SOC/1';'Initial SOC','Battery SOC/2';'Battery SOC','SOC Limit/1';'Braking Energy','Energy Available/1';'Braking Energy','Safe Switch/1';'Energy Available','Safe Switch/2';'Safe Denominator','Safe Switch/3';'Recovered Energy','Recovery Ratio/1';'Safe Switch','Recovery Ratio/2';'Recovery Ratio','Recovery Percentage/1'};
for k=1:size(links,1), w([links{k,1} '/1'],links{k,2}); end
save_system(mdl);
open_system(mdl);
set_param(mdl,'SimulationCommand','update');
sim(mdl);
fprintf('Created %s.slx in %s\n',mdl,pwd);
fprintf('Expected: 300 kJ braking, 226.667 kJ recovered, 75.56%% recovery, 50.105%% SOC.\n');
