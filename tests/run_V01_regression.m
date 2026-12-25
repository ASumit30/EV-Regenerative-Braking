function results = run_V01_regression(modelFile)
% Run from repository root: addpath('tests'); run_V01_regression('path/to/EV_Regen_Baseline_V01.slx')
% Requires original local model. Does not save or overwrite the SLX.
if nargin < 1, modelFile = 'EV_Regen_Baseline_V01.slx'; end
[~,mdl] = fileparts(modelFile);
assert(~bdIsLoaded(mdl),'Close the model (save your work first) before running this test.');
load_system(modelFile);
cleanup = onCleanup(@() close_system(mdl,0));
names = {'Velocity Limit','Kinetic Energy','Braking Power','Braking Energy','Efficiency','Mechanical Braking','Recovered Energy','SOC Limit','Recovery Percentage'};
keys = {'velocity','kinetic','brakePower','brakeEnergy','regenPower','frictionPower','recovered','soc','ratio'};
for j=1:numel(names)
    p=get_param([mdl '/' names{j}],'PortHandles');
    set_param(p.Outport(1),'DataLogging','on','DataLoggingNameMode','Custom','DataLoggingName',keys{j});
end
cases=[20 2;10 2;30 2;20 1;20 4;20 8;0 2];
m=1500; cap=40000; eta=0.85; battery=60*3.6e6;
rows=nan(size(cases,1),12);
for k=1:size(cases,1)
    v=cases(k,1); a=cases(k,2); stop=v/a;
    E=0.5*m*v^2; peak=m*a*v;
    F=max(peak-cap,0)^2/(2*m*a^2);
    R=eta*(E-F);
    ratio=100*R/max(E,1);
    in=Simulink.SimulationInput(mdl);
    in=in.setBlockParameter([mdl '/Acceleration'],'Value',num2str(-a));
    in=in.setBlockParameter([mdl '/Velocity'],'InitialCondition',num2str(v));
    in=in.setBlockParameter([mdl '/Braking Power'],'Gain',num2str(m*a));
    in=in.setModelParameter('StopTime',num2str(max(15,stop+5)),'MaxStep','0.01','RelTol','1e-7','AbsTol','1e-8','SignalLogging','on','SignalLoggingName','logsout');
    out=sim(in); logs=out.logsout;
    s=cell(1,numel(keys));
    for j=1:numel(keys), s{j}=logs.getElement(keys{j}).Values; end
    last=cellfun(@(x) x.Data(end),s);
    t=s{1}.Time; vel=s{1}.Data(:);
    idx=find(vel<=1e-3,1); actualStop=Inf;
    if ~isempty(idx), actualStop=t(idx); end
    fr=trapz(s{6}.Time,s{6}.Data(:));
    conversion=trapz(s{5}.Time,s{5}.Data(:))*(1/eta-1);
    closure=last(4)-last(7)-fr-conversion;
    tol=max(1,0.005*E);
    ok=abs(actualStop-stop)<=0.05 && abs(last(4)-E)<=tol && abs(last(7)-R)<=tol && abs(last(8)-(50+100*R/battery))<=0.001 && abs(last(9)-ratio)<=0.1 && abs(closure)<=tol && abs(last(1))<=1e-3 && abs(last(2))<=tol && abs(s{2}.Data(1)-E)<=tol && abs(max(s{3}.Data)-peak)<=max(1,0.005*peak) && min(vel)>=-1e-6 && max(s{5}.Data)<=eta*cap+1 && min(s{5}.Data)>=-1e-6 && min(s{6}.Data)>=-1e-6 && min(s{8}.Data)>=0 && max(s{8}.Data)<=100;
    rows(k,:)=[v,a,stop,actualStop,E,last(4),R,last(7),ratio,last(9),closure,ok];
    fprintf('T%02d: pass=%d, recovered %.3f kJ, ratio %.4f%%\n',k,ok,last(7)/1000,last(9));
end
results=array2table(rows,'VariableNames',{'Speed_mps','Decel_mps2','ExpectedStop_s','ActualStop_s','ExpectedEnergy_J','ActualEnergy_J','ExpectedRecovery_J','ActualRecovery_J','ExpectedRatio_pct','ActualRatio_pct','ClosureError_J','Pass'});
disp(results);
folder=fullfile(fileparts(fileparts(mfilename('fullpath'))),'results');
if ~isfolder(folder), mkdir(folder); end
writetable(results,fullfile(folder,'V01_regression.csv'));
assert(all(results.Pass==1),'One or more regression tests failed. Inspect the CSV.');
end
