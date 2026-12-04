%% SNR + spectrum
v  = out.yout{2}.Values.Data(:);
vv = v(Nskip+1:Nskip+N);
s  = abs(fft(vv));  s = s(1:N/2)*2/N/FS;
sigbin = 1 + cycles;
fBbin  = round(fB/fs*N) + 1;
noise  = [s(2:sigbin-1); s(sigbin+1:fBbin)];
snr = 10*log10(s(sigbin)^2/sum(noise.^2))
f = (0:N/2-1)/N*fs;
figure('Color','w'); semilogx(f, 20*log10(s)); grid on
xline(fB,'r--','f_B = 1 kHz');
xlabel('Frequency [Hz]'); ylabel('dBFS'); title(sprintf('1st order \\Sigma\\Delta, SNR = %.1f dB', snr))

%% Time-domain graphs
q  = out.yout{1}.Values.Data(:);
k  = (0:length(v)-1)';
x  = A*sin(2*pi*fx*k*Ts);
t  = k*Ts*1e3;
n  = Nskip + (1:2800);
vavg = movmean(v, 50);
figure('Color','w');
subplot(3,1,1); plot(t(n), x(n), 'r', 'LineWidth',1.5); grid on; ylabel('x'); title('Input'); ylim([-1.2 1.2])
subplot(3,1,2); plot(t(n), q(n), 'g'); grid on; ylabel('y'); title('Integrator output'); ylim([-2 2])
subplot(3,1,3); stairs(t(n), v(n), 'Color',[0.6 0.6 1]); hold on
plot(t(n), vavg(n), 'k', 'LineWidth',2); plot(t(n), x(n), 'r--', 'LineWidth',1.5); grid on
ylabel('v'); xlabel('Time [ms]'); ylim([-1.2 1.2]); title('Bitstream, average (black), input (red)')

m = Nskip + (1:64);
figure('Color','w'); hold on; grid on
plot(0:63, x(m), 'r-x', 'LineWidth',1.5); plot(0:63, q(m), 'g', 'LineWidth',1.5); stairs(0:63, v(m), 'b', 'LineWidth',1.5)
legend('x','y (integrator)','v (output)'); xlabel('Time t/T'); ylim([-1.5 1.5]); title('1st Order Sigma-Delta')