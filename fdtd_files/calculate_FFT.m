function [] = calculate_FFT(obj,dt,frequency_unit,number_of_time_steps)
%UNTITLED Summary of this function goes here
%   Detailed explanation goes here

lw=1.5;

switch frequency_unit
    case 'kilohertz'
        freq_str='(kHz)';
        freq_factor=1e-3;
    case 'megahertz'
        freq_str='(MHz)';
        freq_factor=1e-6;
    case 'gigahertz'
        freq_str='(GHz)';
        freq_factor=1e-9;
    otherwise
        freq_str='(Hz)';
        freq_factor=1;
end

%% FFT parameters
NN=number_of_time_steps;
df=1/dt/NN;
F=[0:(NN-1)]*df;
p_fft1=fft(obj,NN);

figure;
subplot(2,1,1);
plot(F*freq_factor, abs(p_fft1),'b-','linewidth',lw);
title('Frequency response')
xlabel(['Frequency ' freq_str]);
ylabel('Magnitude');
grid on; box on;
subplot(2,1,2);
plot(F*freq_factor, angle(p_fft1)*180/pi,'r-','linewidth',lw);
xlabel(['Frequency ' freq_str]);
ylabel('Phase (degrees)');
grid on; box on;
drawnow;


end

