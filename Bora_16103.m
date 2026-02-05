clc
clear all
close all

%%Inputs for the simulation
x = 3;     %Number of animals that are recovered in a day
y = 15;    %Number of sick in a day 
P_0 = 80;  %Number of possible sick at a time t - assume as beginning of the day
S_0 = 20;  %Number of sick at a time t - assume as beginning of the day
m = 30;     %Number of possible sick animals that return to sick in a given time
T = 24;    %Hours in a day
dt = 0.1;  
d = 45;    %Simulation duration in days

N = floor(d*24/dt); %Duration of the simulation in hours
t = linspace(0,N*dt,N+1); 
P = zeros(N+1,1);   % P counts animals that are possible to get sick at time t
S = zeros(N+1,1);   % S counts animals that are already got sick at time t
D = zeros(N+1,1);   % D counts animals that are recovered or dead at time t

%%Initial conditions for P,S,D
P(1) = 100; %P can change according to dimension of the herd
S(1) = 1;   %S is one assuming that the simulation has started after the first known case 
D(1) = 0;   %D is zero at start because there are no recovered or dead at the beginning

gamma = m/(P_0*S_0*T); %Parameter how easy an animal can get sick
alfa = x/(y*T);        %Probability that an animal is moving to recovered-dead category from sick in a time

%%Use of Explicit Euler Method to solve the differential equations 
for n=1:N
    P(n+1) = P(n) - dt*gamma*P(n)*S(n);                 %%Equation 3.13 from the report
    S(n+1) = S(n) + dt*gamma*P(n)*S(n)-dt*alfa*S(n);    %%Equation 3.14 from the report
    D(n+1) = D(n) + dt*alfa*S(n);                       %%Equation 3.15 from the report
end

%%Plotting
plot(t,P,'r','LineWidth',1)
hold on
plot(t,S,'b','LineWidth',1)
plot(t,D,'k','LineWidth',1)
xlabel("Time in hours")
ylabel("Herd Population")
legend('Possible Sick','Sick','Dead or recovered','Location','Best')
title("Development of animal disease in a production facility")