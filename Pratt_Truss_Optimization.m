%% FOUR-PANEL PRATT TRUSS - DIMENSION OPTIMIZATION
% Units: N, mm, MPa, kg (group lengths in m).
% Requires Optimization Toolbox. Local functions at end of script.
clear; clc; close all;

%% 1. Fixed components and constants
rhoAl = 2700;
rhoWood = 773;
g = 9.81;
Sy = 276;
P = 30000;
limit = 25;

mCross = 3*rhoAl*2*(0.010)^2;
mDeck = rhoWood*12*2*0.008;
mFixed = mCross + mDeck;
RFixed = mFixed/0.0054;

names = ["AB, FH"; "BD, DF"; "AC, GH"; "CE, EG"; ...
         "BC, FG"; "DE"; "BE, EF"];
Lgroup = [7.81; 6.082; 6; 6; 5; 3; 7.81];
idx = [1; 2; 5; 6; 7];
Amin = [63.67; 55.10; 27.17; 18.10; 7.07];
cC = [776.7803; 339.7678; 352.1739; 352.1739; ...
      135.8696; 18.1159; -14.3848];
cE = [776.7803; 679.5357; 352.1739; 352.1739; ...
      0; 36.2319; 57.5393];
kWeight = 1.7658e-6;
kBend = 35.81; % Retained from handwritten equations.
Nped = [-8786.53; -7603.45; 6750; 6750; 3750; 2500; 976.28];

%% 2. Design vector and dimensional bounds
% x = [D1,t1,D2,t2,b3,h3,tf3,tw3,b4,h4,tf4,tw4,...
%      D5,t5,D6,t6,D7,t7]
lb = [25 2 25 2 25 50 3 2 25 50 3 2 25 2 25 2 25 2]';
ub = [150 10 150 10 100 200 12 10 100 200 12 10 ...
      150 10 150 10 150 10]';
x0 = [40 3 40 3 40 80 4 3 40 80 4 3 40 3 40 3 40 3]';

%% 3. Objective and constraints
objective = @(x) bridgeMass(x,Lgroup,mFixed);
nonlcon = @(x) constraints(x,Lgroup,RFixed,kWeight,kBend,...
                          idx,Amin,cC,cE,limit);
options = optimoptions('fmincon','Algorithm','sqp',...
    'Display','iter','MaxIterations',2000,...
    'MaxFunctionEvaluations',50000,'ConstraintTolerance',1e-9,...
    'OptimalityTolerance',1e-9,'StepTolerance',1e-12);

%% 4. Optimize dimensions
[xopt,massOpt,exitflag,output] = fmincon(objective,x0,...
    [],[],[],[],lb,ub,nonlcon,options);
[c,~] = nonlcon(xopt);
if exitflag <= 0 || max(c)>1e-7 || ...
        any(xopt<lb-1e-7) || any(xopt>ub+1e-7)
    error('Solver did not establish a converged feasible design.');
end

%% 5. Final structural calculations
[A,I,D,t,b,h,tf,tw] = sectionProperties(xopt);
[R,Rtotal,lambda,deltaC,deltaE,deltaMid] = structuralState(...
    A,I,Lgroup,RFixed,kWeight,kBend,cC,cE);
massGroup = 0.0054*Lgroup.*A;
mTrusses = sum(massGroup);
mTotal = mTrusses+mFixed;
WTotal = mTotal*g;
wDead = WTotal/(2*12000); % N/mm per truss
Mmax = wDead*3000^2/8;
Vmax = wDead*3000/2;
Ntotal = lambda*Nped;
sigmaAxial = abs(Ntotal)./A;
sigmaBending = zeros(7,1);
sigmaBending(3:4) = Mmax*h(3:4)./(2*I(3:4));
sigmaCombined = sigmaAxial+sigmaBending;
FoSAxial = Sy./sigmaAxial;
FoSCombined = Sy./sigmaCombined;
Ay = (P/2+WTotal/2)/2;
Hy = Ay;
requiredArea = Amin*lambda;

%% 6. Results
fprintf('\nFIXED COMPONENTS AND MASS\n');
fprintf('Crossbeams: %.6f kg\nDecking: %.6f kg\n',mCross,mDeck);
fprintf('Fixed mass: %.6f kg\nSingle truss: %.6f kg\n',mFixed,mTrusses/2);
fprintf('Both trusses: %.6f kg\nTotal bridge: %.6f kg\n',mTrusses,mTotal);
fprintf('Total weight: %.6f N\nObjective: %.6f kg\n',WTotal,massOpt);
fprintf('R: %.6f\nRtotal: %.6f\nLambda: %.9f\n',R,Rtotal,lambda);

sectionType = repmat("CHS",7,1);
sectionType(3:4) = "I-beam";
sectionResults = table(names,sectionType,A,I,D,t,b,h,tf,tw,massGroup,...
 'VariableNames',{'Members','Section','Area_mm2','Inertia_mm4',...
 'Diameter_mm','WallThickness_mm','FlangeWidth_mm','Height_mm',...
 'FlangeThickness_mm','WebThickness_mm','GroupMass_kg'});
disp(sectionResults);

axialResults = table(names(idx),A(idx),requiredArea,A(idx)-requiredArea,...
 'VariableNames',{'Members','Area_mm2','RequiredArea_mm2','Margin_mm2'});
disp(axialResults);

memberResults = table(names,Ntotal/1000,sigmaAxial,sigmaBending,...
 sigmaCombined,FoSAxial,FoSCombined,'VariableNames',...
 {'Members','Force_kN','Axial_MPa','Bending_MPa','Combined_MPa',...
 'AxialFoS','CombinedFoS'});
disp(memberResults);
fprintf('Combined stresses are diagnostic only, not constraints.\n');
fprintf('\nDEFLECTIONS AND LOADS\n');
fprintf('C and G: %.6f mm\nE: %.6f mm\nCE and EG midpoint: %.6f mm\n',...
 deltaC,deltaE,deltaMid);
fprintf('Dead load per truss: %.6f N/mm\n',wDead);
fprintf('Local moment: %.6f Nmm\nLocal shear: %.6f N\n',Mmax,Vmax);
fprintf('Ax = 0 N; Ay = %.6f N; Hy = %.6f N\n',Ay,Hy);
fprintf('Max normalized constraint residual: %.3e\n',max(c));
fprintf('Exit flag: %d; Iterations: %d\n',exitflag,output.iterations);
fprintf('All specified constraints satisfied to numerical tolerance.\n');

%% 7. Mass distribution and exports
categories = ["Upper chord"; "Lower chord"; "Verticals"; ...
              "Diagonals"; "Crossbeams"; "Decking"];
masses = [sum(massGroup(1:2));sum(massGroup(3:4));...
          sum(massGroup(5:6));massGroup(7);mCross;mDeck];
massResults = table(categories,masses,100*masses/mTotal,...
 'VariableNames',{'Component','Mass_kg','MassPercentage'});
disp(massResults);
pos = [0;3;4.5;6;7.5;9;12];
defl = [0;deltaC;deltaMid;deltaE;deltaMid;deltaC;0];
deflectionResults = table(pos,defl,'VariableNames',...
 {'Position_m','DownwardDeflection_mm'});
writetable(sectionResults,'OptimizedSections.csv');
writetable(memberResults,'MemberResults.csv');
writetable(massResults,'MassDistribution.csv');
writetable(deflectionResults,'DeflectionResults.csv');
writetable(axialResults,'AxialConstraints.csv');

%% 8. Plots
figure; pie(masses); legend(categories,'Location','eastoutside');
title('Bridge Mass Distribution');
figure; bar(A); xticks(1:7); xticklabels(names); xtickangle(45);
ylabel('Area (mm^2)'); title('Optimized Areas'); grid on;
figure; bar(Ntotal/1000); xticks(1:7); xticklabels(names); xtickangle(45);
ylabel('Axial Force (kN)'); title('Member Forces'); grid on;
figure; plot(pos,-defl,'-o','LineWidth',2); hold on;
yline(-limit,'--r','Limit'); xlabel('Position (m)');
ylabel('Vertical Displacement (mm)'); title('Evaluated Deflections'); grid on;
figure; bar(FoSAxial); hold on; yline(2,'--r','Reference FoS');
xticks(1:7); xticklabels(names); xtickangle(45);
ylabel('Axial FoS'); title('Axial Factors of Safety'); grid on;

%% LOCAL FUNCTIONS
function mass = bridgeMass(x,Lgroup,mFixed)
    A = sectionProperties(x);
    mass = 0.0054*(Lgroup.'*A)+mFixed;
end

function [A,I,D,t,b,h,tf,tw] = sectionProperties(x)
    A = zeros(7,1); I = zeros(7,1);
    D = nan(7,1); t = D; b = D; h = D; tf = D; tw = D;
    tubeGroups = [1 2 5 6 7];
    tubeStarts = [1 3 13 15 17];
    for k = 1:5
        j = tubeGroups(k); s = tubeStarts(k);
        D(j) = x(s); t(j) = x(s+1);
        A(j) = pi*t(j)*(D(j)-t(j));
        I(j) = pi/64*(D(j)^4-(D(j)-2*t(j))^4);
    end
    for j = 3:4
        s = 5+4*(j-3);
        b(j)=x(s); h(j)=x(s+1); tf(j)=x(s+2); tw(j)=x(s+3);
        A(j)=2*b(j)*tf(j)+(h(j)-2*tf(j))*tw(j);
        I(j)=(b(j)*h(j)^3-(b(j)-tw(j))*(h(j)-2*tf(j))^3)/12;
    end
end

function [R,Rtotal,lambda,deltaC,deltaE,deltaMid] = structuralState(...
    A,I,Lgroup,RFixed,kWeight,kBend,cC,cE)
    R = Lgroup.'*A;
    Rtotal = R+RFixed;
    lambda = 1+kWeight*Rtotal;
    deltaC = lambda*sum(cC./A);
    deltaE = lambda*sum(cE./A);
    deltaMid = (deltaC+deltaE)/2+kBend*Rtotal/I(4);
end

function [c,ceq] = constraints(x,Lgroup,RFixed,kWeight,kBend,...
                              idx,Amin,cC,cE,limit)
    [A,I,D,t,b,h,tf,tw] = sectionProperties(x);
    [~,~,lambda,~,deltaE,deltaMid] = structuralState(...
        A,I,Lgroup,RFixed,kWeight,kBend,cC,cE);
    cAxial = Amin*lambda./A(idx)-1;
    cJoint = deltaE/limit-1;
    cMid = deltaMid/limit-1;
    % Tube proportions: 6 <= D/t <= 40.
    cTube = [6*t(idx)./D(idx)-1; D(idx)./(40*t(idx))-1];
    % I-beam proportions: 1 <= h/b <= 3; 1 <= tf/tw <= 2.5.
    j = 3:4;
    cI = [b(j)./h(j)-1; h(j)./(3*b(j))-1; ...
          tw(j)./tf(j)-1; tf(j)./(2.5*tw(j))-1];
    % All strict geometry inequalities are already guaranteed by
    % the dimensional bounds: D>2t, h>2tf, b>tw, dimensions>0.
    c = [cAxial;cJoint;cMid;cTube(:);cI(:)];
    ceq = [];
end
