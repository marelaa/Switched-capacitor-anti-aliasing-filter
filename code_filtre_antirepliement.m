
close all

%vecteur frequence
n=0:0.02:7;
f=10.^n;

%integrateur a capacite commutee
Fn=10e6;
C1 = 1e-9;
C2 = 7.95e-9;
tau=C2/(C1*Fn); % Exprimer tau en fonction de C1,C2 et Fn

%Filtre1
R11=1e3;
R14=1e3;
R12=250;
R13=258.8;

%Filtre2
R21=1e3;
R24=1e3;
R22=250;
R23=353.6;


%Filtre3
R31=1e3;
R34=1e3;
R32=250;
R33=965.25;



H1=-1./(1+R14/R13*tau*i*2*pi*f+(R14/R12)*tau^2*(i*2*pi*f).^2); % XXX represente une resistance (R1(***)R4)
H2=-1./(1+R24/R23*tau*i*2*pi*f+(R24/R22)*tau^2*(i*2*pi*f).^2); 
H3=-1./(1+R34/R33*tau*i*2*pi*f+(R34/R32)*tau^2*(i*2*pi*f).^2); 

H1n=20*log10(abs(H1));
H2n=20*log10(abs(H2));
H3n=20*log10(abs(H3));

figure(1)
semilogx(f,H1n,f,H2n,f,H3n)
legend('H1n','H2n','H3n')
xlabel('Frequence Hz)')
ylabel('Gain (dB)')
grid on

Htot=H1.*H2.*H3;
Htotn=20*log10(abs(Htot));


figure(2)
semilogx(f,Htotn)
xlabel('Frequence Hz)')
ylabel('Gain (dB)')
grid on
