clc; clear;

% --------------------
% Parameter fisik
% --------------------
cp = 1.005;   % kJ/(kg.K)

% Tarif listrik (Rp/kWh)
lambda = @(t) (t<4)*1200 + (t>=4 & t<9)*1700 + (t>=9)*1300;

% Suhu luar (°C)
Tout = @(t) 30 + 3*sin(pi*t/10);

% COP sebagai fungsi suhu supply
COP = @(Ts) 0.08*Ts + 0.6;

% --------------------
% Fungsi biaya
% x(1) = Ts  (°C)
% x(2) = m   (kg/s)
% --------------------
cost = @(x) integral(@(t) ...
    ( x(2)*cp.*(Tout(t)-x(1)) ./ COP(x(1)) ) .* lambda(t), ...
    0, 10);

% --------------------
% Batas optimasi
% --------------------
lb = [24 0.8];     % [Ts_min, m_min]
ub = [27 2.5];     % [Ts_max, m_max]
x0 = [25 1.5];     % tebakan awal

% --------------------
% Optimasi
% --------------------
options = optimoptions('fmincon',...
    'Display','iter',...
    'Algorithm','interior-point');

[x_opt, Cmin] = fmincon(cost, x0, ...
    [], [], [], [], lb, ub, [], options);

