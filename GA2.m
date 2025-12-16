clc;
clear;

% ---------------------------------------------------
% Optimasi konsumsi energi HVAC menggunakan GA
% ---------------------------------------------------

% Jumlah variabel
nvars = 2;   % [Ts, md]

% Batas bawah dan atas
lb = [24, 0.8];   % Ts_min, md_min
ub = [27, 2.5];   % Ts_max, md_max

% Fungsi objektif
fitnessFcn = @(x) costHVAC(x);

% Opsi Genetic Algorithm 
opts = optimoptions('ga', ...
    'PopulationSize', 50, ...
    'MaxGenerations', 20, ...
    'CrossoverFraction', 0.8, ...
    'MutationFcn', @mutationadaptfeasible, ... %AGARTIDAKMELANGGARCONSTRAIN 
    'EliteCount', 2, ...
    'SelectionFcn', @selectiontournament, ...
    'Display', 'iter', ...
    'PlotFcn', {@gaplotbestf});

% Menjalankan GA
[x_ga, J_ga] = ga(fitnessFcn, nvars, ...
    [], [], [], [], lb, ub, [], opts);

% Hasil optimasi
Ts_opt = x_ga(1);
md_opt = x_ga(2);

fprintf('\n===== HASIL OPTIMASI GA =====\n');
fprintf('Suhu setpoint optimal Ts = %.2f °C\n', Ts_opt);
fprintf('Laju aliran massa optimal md = %.2f kg/s\n', md_opt);
fprintf('Biaya energi minimum     = Rp %.2f\n', J_ga);
