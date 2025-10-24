addpath 'C:\Users\Nils\Google Drive\Skolarbete\Lth\Specialisering\FMSF10 Station?ra Stokastiska Processer\Labbar\Lab 1\all_files'
%%%%% Byt ut ? mot ? i path %%%%%%

%% 3.1

load('data1.mat');
close all
plot(data1.x)

m = mean(data1.x)                         % Calculate mean
sigma = std(data1.x)                      % Calculate standard deviation
n = length(data1.x)
cint = [m + 1.96*sigma/sqrt(n), m-1.96*sigma/sqrt(n)]     % Calculate conf interval

% We cannot tell for sure if this has a zero mean, but as it's withing our
% confidence interval it might have.

% Not a zero mean 

%% 3.2
load('covProc')
close all
for k=1:1:3
    figure(k)
    plot(covProc(1:end-k),covProc(k+1:end),'.')
end
% The scatterpots reprecent the correlation between our data points (random
% variables?) for different distances k (tau).
% So for k=1 we have negative correlation, k=2 positive and k=3 no.
%% 3.2
% Estimate and plot covariance function
[ycov,lags]=xcov(covProc,20,'biased');
[ycorr,lags]=xcov(covProc,20,'coeff');
close all
plot(lags,ycov)
figure(2)
plot(lags,ycorr)
% Looks like expected, correlation 1 for tau = 0, i.e. completely
% correlated as it is the same point

%% 3.3
simuleraenkelsumma()
%% 
spekgui
% The amplitude of the spectral amplitudes varies. This due to the fact
% 

%% 4.1
load('cello.mat');
load('trombone.mat');

% Keynote at 220 Hz (A). Cello 18, Trombone 5-7, 50 Hz (from power grid)

%% 4.2 Cello
n=2;
cello2.x=cello.x(1:n:end);
cello2.dt=cello.dt*n;

cello3.x=cello.x(1:3:end);
cello3.dt=cello.dt*3;

cello4.x=cello.x(1:4:end);
cello4.dt=cello.dt*4;


%% 4.2 Trombone
n=2;
trombone2.x=trombone.x(1:n:end);
trombone2.dt=trombone.dt*n;


%% 4.3
cello22.x=decimate(cello.x,2)
cello22.dt=cello.dt*2


