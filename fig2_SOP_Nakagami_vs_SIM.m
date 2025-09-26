function fig_SOP_Nakagami_threecurves_basic
% fig_SOP_Nakagami_threecurves_basic
% Three SOP curves (Nakagami/Nakagami). Each curve = analytical (line) + simulation (markers).
% Legend is auto-created so you can edit/rename entries in MATLAB Property Editor.

clear; clc; rng(202);

% ----- X-axis (secrecy threshold) -----
Rs_vec = linspace(0, 3, 41);
mkIdx  = 1:3:numel(Rs_vec);  % sparser markers

% ----- Three parameter sets: [m_b, Omega_b, m_e, Omega_e] -----
P = [ 3.0, 10.0,  2.5,  7.0;   % Curve 1
      2.0,  8.0,  1.8,  6.5;   % Curve 2
      4.0, 12.0,  3.0,  9.0 ]; % Curve 3
nCurves = size(P,1);

% ----- Monte Carlo sample size -----
Nmc = 5e5;

% ----- Simple styling -----
C  = [0.00 0.45 0.74;   % blue
      0.85 0.33 0.10;   % red
      0.00 0.60 0.00];  % green
MK = {'o','s','^'};

% ----- Figure -----
figure('Name','SOP: Nakagami/Nakagami (basic)','Color','w'); hold on; box on; grid on;
xlabel('R_s^{th} (bits/s/Hz)');
ylabel('Secrecy Outage Probability (SOP)');
title('SOP — Nakagami-m: Analytical (line) + Simulation (markers)');

% ----- Loop over the three curves -----
for i = 1:nCurves
    mb = P(i,1);  Omegab = P(i,2);    % Bob
    me = P(i,3);  Omegae = P(i,4);    % Eve

    % Bob CDF
    Fb = @(x) gammainc( (mb/Omegab).*x , mb, 'lower');

    % Eve PDF
    c_e = exp(me*log(me) - me*log(Omegae) - gammaln(me));
    fe  = @(x) c_e .* x.^(me-1) .* exp(-(me/Omegae).*x);

    % Analytical SOP
    sop_ana = zeros(size(Rs_vec));
    for j = 1:numel(Rs_vec)
        T = 2.^Rs_vec(j) - 1;
        integrand = @(x) Fb( T*(1 + x) ) .* fe(x);
        sop_ana(j) = integral(integrand, 0, Inf, 'RelTol',1e-7, 'AbsTol',1e-12);
    end

    % Simulation SOP
    theta_b = Omegab / mb;   gb = gamrnd(mb, theta_b, [Nmc,1]);   % Bob SNR
    theta_e = Omegae / me;   ge = gamrnd(me, theta_e, [Nmc,1]);   % Eve SNR
    sop_sim = arrayfun(@(Rs) mean( log2((1+gb)./(1+ge)) < Rs ), Rs_vec);

    % Plot
    plot(Rs_vec, sop_ana, '-', 'LineWidth', 2.0, 'Color', C(i,:));     % analytical
    plot(Rs_vec(mkIdx), sop_sim(mkIdx), MK{i}, 'MarkerSize',6, ...     % simulation
         'MarkerEdgeColor',C(i,:), 'MarkerFaceColor',[1 1 1], ...
         'LineStyle','none', 'LineWidth',1.2);
end

xlim([Rs_vec(1) Rs_vec(end)]); ylim([0 1]);

% --- This creates default legend entries (editable in Property Editor) ---
legend('show','Location','southeast');

end
