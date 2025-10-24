%% Lab 2
addpath 'C:\Users\Nils\Google Drive\Skolarbete\Lth\Specialisering\FMSF10 Station?ra Stokastiska Processer\Labbar\all_files'
load('unknowndata')

plot(linspace(0,1,16),data,'o')
%% 
data_mean = mean(data)
x = data-data_mean
plot(linspace(0,1,16),x,'-o')
%% 
X = fft(x)
plot(linspace(0,1,16),X,'-o')
%% Periodogram (Spectral Density Estimate)
n = length(data);
Rhat = (X.*conj(X))/n;
f = [0:n-1]/n;
figure(1)
plot(f,Rhat,'o-')

%% Q1 What do you see? Can you say anything about the signal?
%
% The frequence is around 0.2 Hz (1.875) and is probably a sinosoid.
%

%% Zero Padding Periodogram (Spectral Density Estimate)
% Adds zeros for faster computations and higher resolution (don't quite get
% this.)
N = 1024;
X2 = fft(x,N);
Rhat2 = (X2.*conj(X2))/n;
f2 = [0:N-1]/N;
figure(2)
plot(f2,Rhat2','o-')

%% Q2 How does the use of zero-padding change your spectral estimate? The
%  unknown signal is a realization of a cosine function process, what should
%  the actual covariance function look like? Can you identify the frequency?
%
%  Higher resolution and faster computation if 2^n. Frequency at 0.2 Hz 
%  (almost exact).
%
% -------------------------------------------------------------------------

%% Coherence Function
% Inverse transforms the Periodogram to 
rhat2=ifft(Rhat2);
figure(3)
plot([0:15],rhat2(1:16))

%% Can you explain the shape of the estimate from theory?
% 
% DO DIS LAT?R
% -------------------------------------------------------------------------

%% 4 Spectral Estimates

e = randn(500,1);
modell.A=[1 -2.39 3.35 -2.34 0.96];
modell.C=[1 0 1];
x = filter(modell.C, modell.A, e);
figure(1)
plot(x)

%%

[H,w]=freqz(modell.C,modell.A,2048);
R = abs(H).^2;
figure(2)
plot(w/2/pi,10*log10(R))
%%
figure(3)
periodogram(x,[],4096);
figure(4)
periodogram(x,[hanning(500)],4096);

%%  How does the periodogram and the Hanning windowed periodogram
%   differ? Sketch the estimates and explain.
%
%   The first estimate has a lot of leakage and does not show the spike for
%   the higher frequiencies and does not even appear to go below zero.
% 
% -------------------------------------------------------------------------

%%

figure(5)
[Rhat,f]=periodogram(x,[],4096,1);
plot(f,Rhat) % Linear scale
semilogy(f,Rhat) % Logarithmic scale
%%
n = length(x)
K = 10;
L = 2*n/(K+1)
figure(6)
pwelch(x,hanning(L),[],4096);

%%
Rhate=periodogram(e,[],4096);
Rhatew=pwelch(e,hanning(L),[],4096);
var(Rhate)/var(Rhatew)

%% Q. What is the average relation between the two variances? Is this in
%  concordance with theory?
%
%   We should get K, so it does not concord with theory
%
%% ()()
pmtm(x,(10-1)/2,[],4096);


%% 5

load('eegdata12')
spekgui

%% Which sequence is most likely to come from the 12 Hz flickering light?
% 
% data2
% 
%% 
load('eegdatax')

%% Can you judge which frequency it has and which sequence it is introduced into?
%
%  data3, around 16 Hz
%
%% 6.1

load('threeprocessdata')
n = length(y1);

%% Data

figure(1)
plot(y1)

figure(2)
plot(y2)

figure(3)
plot(y3)
%% Covariance

figure(1)
plot(xcov(y1))

figure(2)
plot(xcov(y2))

figure(3)
plot(xcov(y3))

%% Spectral density

N = 1024;

Y1 = fft(y1-mean(y1),N);
Rhat1 = (Y1.*conj(Y1))/n;
f1 = [0:N-1]/N;
figure(1)
plot(f1,Rhat1')

Y2 = fft(y2-mean(y2),N);
Rhat2 = (Y2.*conj(Y2))/n;
f1 = [0:N-1]/N;
figure(2)
plot(f1,Rhat2')

Y3 = fft(y3-mean(y3),N);
Rhat3 = (Y3.*conj(Y3))/n;
f3 = [0:N-1]/N;
figure(3)
plot(f3,Rhat3')

% %% Covariance again.
% l = 500;
% 
% rhat1=ifft(Rhat1);
% figure(1)
% plot([0:l-1],rhat1(1:l))
% 
% rhat2=ifft(Rhat2);
% figure(2)
% plot([0:l-1],rhat2(1:l))
% 
% rhat3=ifft(Rhat3);
% figure(3)
% plot([0:l-1],rhat3(1:l))

%%
K = 10;
L = 2*n/(K+1)

figure(1)
pwelch(y1,hanning(L),[],N)

figure(2)
pwelch(y2,hanning(L),[],N)

figure(3)
pwelch(y3,hanning(L),[],N)

%%  Compare your periodograms and Welch spectra and the true spectral
%   densities of Figure 2. Identify which sequence that belongs to each of the
%   spectral densities, A, B and C. Sketch and explain.
% 
%   y1 -> B
%   y2 -> A
%   y3 -> C
%% 6.2

figure(1)
mscohere(x1,y1,hanning(L),[],4096)

figure(2)
mscohere(x3,y1,hanning(L),[],4096)

%% What is the coherence spectral density according to theory? Relating
%  to this knowledge, which of your coherence estimates seems to be correct?
%  Were the names of the input sequences shifted?
%
%  Coherence should be close to 1 so the names were shifted.
%


























