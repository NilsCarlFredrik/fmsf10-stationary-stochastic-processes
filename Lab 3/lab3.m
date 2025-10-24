%% 3.1 Preprocess

C = 1;
a1 = 0.5;
A = [1 a1];

%% 3.1 Spectral Density

[H,w] = freqz(C,A); 
R = abs(H).^2;
figure()
plot(w/2/pi,R)

%% 3.1 Covariance Function

H = freqz(C,A,512,'whole');
Rd=abs(H).^2;
r=ifft(Rd);
stem([0:49],r(1:50))

%% 3.1 Realization

m = 0;
sigma = 1;
n = 400;
e = normrnd(m,sigma,1,n);

x = filter(C,A,e);
figure()
plot([0:n-1],x)

%% 3.2 Preprocess

A = [1 -1 0.5];
C = [1 1 0.5];

P = roots(A); %inverse by A = poly(P)
Z = roots(C);

zplane(Z,P)
% zplane(C,A)

%% 4

help armagui

armagui

%% 5 Preprocess

run lab3_extra.m

%% 
sound(x,Fs)

plot((1:length(x)),x)

mean(x)





















































