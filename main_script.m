% main_script.m 
% AM 147 Final Project 
% Team members: Brandon Lee, Kerry Chen, Trevan Cooley
clear; clc; close all;

%% Parameters
params_base.g  = 9.81;
params_base.m1 = 1.0;
params_base.m2 = 1.0;
params_base.L1 = 1.0;

L2_vals = [0.25, 0.50];
dt_vals = [0.10, 0.01];
tspan   = [0, 5];
y0      = [pi/3; 0; 2*pi/3; 0];   % [theta1; omega1; theta2; omega2]

stateNames = {'$\theta_1$', '$\dot{\theta}_1$', '$\theta_2$', '$\dot{\theta}_2$'};
stateUnits = {'rad', 'rad/s', 'rad', 'rad/s'};

results = struct();
cfg = 0;

fprintf('SUMMARY');


for iL = 1:numel(L2_vals)
    for idt = 1:numel(dt_vals)
        cfg = cfg + 1;

        params = params_base;
        params.L2 = L2_vals(iL);
        dt = dt_vals(idt);

        f = @(t,y) double_pendulum_ode(t, y, params);

        t_ref = (tspan(1):dt:tspan(2)).';

        % ode45 - using this as the main 
        tic;
        opts = odeset('RelTol',1e-10,'AbsTol',1e-12);
        sol_ref = ode45(f, tspan, y0, opts);
        y_ref = deval(sol_ref, t_ref).';   % N x 4
        time_ref = toc;

        %Euler 
        tic;
        [t_e, y_e] = euler_method(f, tspan, y0, dt);
        time_e = toc;

        % Trapezoid
        tic;
        [t_t, y_t] = trapezoid_method(f, tspan, y0, dt);
        time_t = toc;

        %RK4 
        tic;
        [t_r, y_r] = rk4_method(f, tspan, y0, dt);
        time_r = toc;

  % errors vs ode45
        [err_e, rmse_e] = compute_errors(y_e, y_ref);
        [err_t, rmse_t] = compute_errors(y_t, y_ref);
        [err_r, rmse_r] = compute_errors(y_r, y_ref);

        results(cfg).L2       = params.L2;
        results(cfg).dt       = dt;
        results(cfg).params   = params;
        results(cfg).t_ref    = t_ref;   results(cfg).y_ref  = y_ref;
        results(cfg).t_e      = t_e;     results(cfg).y_e    = y_e;    results(cfg).err_e = err_e;  results(cfg).rmse_e = rmse_e;  results(cfg).time_e = time_e;
        results(cfg).t_t      = t_t;     results(cfg).y_t    = y_t;    results(cfg).err_t = err_t;  results(cfg).rmse_t = rmse_t;  results(cfg).time_t = time_t;
        results(cfg).t_r      = t_r;     results(cfg).y_r    = y_r;    results(cfg).err_r = err_r;  results(cfg).rmse_r = rmse_r;  results(cfg).time_r = time_r;
        results(cfg).time_ref = time_ref;

        % print timing and RMSE to console
        fprintf('\nConfig: L2 = %.2f m, dt = %.2f s\n', params.L2, dt);
        fprintf('  ode45      time: %.6f s\n', time_ref);
        fprintf('  Euler      time: %.6f s  |  RMSE: [%.3e %.3e %.3e %.3e]\n', time_e, rmse_e);
        fprintf('  Trapezoid  time: %.6f s  |  RMSE: [%.3e %.3e %.3e %.3e]\n', time_t, rmse_t);
        fprintf('  RK4        time: %.6f s  |  RMSE: [%.3e %.3e %.3e %.3e]\n', time_r, rmse_r);
    end
end

% dt = 0.01 
fine_indices = [];
for k = 1:numel(results)
    if abs(results(k).dt - 0.01) < 1e-12
        fine_indices(end+1) = k; %#ok<SAGROW>
    end
end

for idx = fine_indices
    r = results(idx);

    % use top = trajectories and bottom = abs errors
    fig = figure('Color','w','Position',[80 80 1450 760]);
    tiledlayout(2,4,'TileSpacing','compact','Padding','compact');

    sgtitle(sprintf('Double Pendulum Method Comparison: L_2 = %.2f m, \\Delta t = %.2f s', ...
        r.L2, r.dt), 'FontWeight','bold', 'FontSize',16, 'Interpreter','tex');

    for s = 1:4
        nexttile(s);
        plot(r.t_e,   yclip(r.y_e(:,s)), 'LineWidth',1.2); hold on;
        plot(r.t_t,   yclip(r.y_t(:,s)), 'LineWidth',1.2);
        plot(r.t_r,   yclip(r.y_r(:,s)), 'LineWidth',1.2);
        plot(r.t_ref, r.y_ref(:,s), 'k--', 'LineWidth',2.0);
        grid on;
        xlabel('Time (s)');
        ylabel([stateNames{s} ' (' stateUnits{s} ')'], 'Interpreter','latex');
        title(['State: ' stateNames{s}], 'Interpreter','latex');

        if s == 1
            legend('Euler','Trapezoid','RK4','ode45','Location','best');
        end
    end
%abs errors here, using log scale vs ode45 

    for s = 1:4
        nexttile(4+s);
        semilogy(r.t_ref, max(r.err_e(:,s), eps), 'LineWidth',1.2); hold on;
        semilogy(r.t_ref, max(r.err_t(:,s), eps), 'LineWidth',1.2);
        semilogy(r.t_ref, max(r.err_r(:,s), eps), 'LineWidth',1.2);
        grid on;
        xlabel('Time (s)');
        ylabel(['|Error| in ' stateNames{s}], 'Interpreter','latex');
        title(['Error: ' stateNames{s}], 'Interpreter','latex');

        if s == 1
            legend('Euler','Trapezoid','RK4','Location','best');
        end
    end

    baseName = sprintf('comparison_L2_%0.2f_dt_%0.2f', r.L2, r.dt);
    baseName = strrep(baseName, '.', 'p');
    exportgraphics(fig, [baseName '.png'], 'Resolution', 300);
end

%% summary table
summaryCell = cell(numel(results), 11);
for k = 1:numel(results)
    r = results(k);
    summaryCell{k,1}  = r.L2;
    summaryCell{k,2}  = r.dt;
    summaryCell{k,3}  = r.time_e;
    summaryCell{k,4}  = r.time_t;
    summaryCell{k,5}  = r.time_r;
    summaryCell{k,6}  = norm(r.rmse_e,2);
    summaryCell{k,7}  = norm(r.rmse_t,2);
    summaryCell{k,8}  = norm(r.rmse_r,2);
   
end

summaryTable = cell2table(summaryCell, 'VariableNames', ...
    {'L2_m','dt_s','Euler_time_s','Trap_time_s','RK4_time_s', ...
     'Euler_RMSE_norm','Trap_RMSE_norm','RK4_RMSE_norm', ...
     'Euler_stable','Trap_stable','RK4_stable'});

disp('Compact performance summary');
disp(summaryTable);

%% Animation
% using RK4 at dt = 0.01 and L2=0.5 
anim_idx = [];
for k = 1:numel(results)
    if abs(results(k).L2 - 0.50) < 1e-12 && abs(results(k).dt - 0.01) < 1e-12
        anim_idx = k;
    end
end

if ~isempty(anim_idx)
    r = results(anim_idx);
    animate_double_pendulum(r.t_r, r.y_r, r.params, ...
        'Double Pendulum Animation: $L_2 = 0.50$ m (RK4, $\Delta t = 0.01$)', 2);
end

function [err, rmse] = compute_errors(y_num, y_ref)
    err  = abs(y_num - y_ref);
    % if any values blow up, cap them so plotting doesn't crash
    err(~isfinite(err)) = 1e12;
    rmse = sqrt(mean((y_num - y_ref).^2, 1));  % one RMSE value per state
end

function yout = yclip(yin)
    yout = yin;
    bad = ~isfinite(yout);
    yout(bad) = NaN;
end
