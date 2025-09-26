% fig_OP_GG_threecurves_groupedlegend.m
% Outage Probability (OP) under Generalized-Gamma fading
% Three distinct curves, each showing:
%   - Analytical (solid line)
%   - Simulation (markers)
% Legend shows only THREE entries (Curve 1/2/3).

function fig_OP_GG_threecurves_groupedlegend
clear; clc; rng(303);

% ---------------- Threshold vector ----------------
Gamma_vec = linspace(0, 25, 200);

% ---------------- Define THREE parameter sets (m, beta, Omega) ----------------
P = [ ...
    1.8, 1.2,  9.0;   % Curve 1
    2.5, 1.0, 11.0;   % Curve 2
    1.5, 1.6,  7.5];  % Curve 3
nCurves = size(P,1);

% ---------------- Monte Carlo sample size for simulation ----------------
Nmc = 5e5;

% ---------------- Visual styling ----------------
C  = [0.00 0.45 0.74;   % blue   (Curve 1)
      0.85 0.33 0.10;   % red    (Curve 2)
      0.00 0.60 0.00];  % green  (Curve 3)
MK = {'o','s','^'};     % marker styles
mkIdx = 1:10:numel(Gamma_vec);  % sparse markers

figure('Name','OP (GG): 3 Curves (Analytical + Simulation)','Color','w'); hold on;

% Dummy handles for legend
hLeg = gobjects(nCurves,1);

for i = 1:nCurves
    m     = P(i,1);
    beta  = P(i,2);
    Omega = P(i,3);

    % ---------- Analytical OP (CDF) ----------
    op_ana = gammainc( (Gamma_vec./Omega).^beta , m, 'lower' );

    % ---------- Simulation ----------
    % If U ~ Gamma(m,1), then gamma = Omega * U^(1/beta)
    U  = gamrnd(m,1,[Nmc,1]);
    snr = Omega .* (U.^(1/beta));
    op_sim = arrayfun(@(thr) mean(snr < thr), Gamma_vec);

    % ---------- Plot (hidden from legend) ----------
    plot(Gamma_vec, op_ana, '-', 'LineWidth',2.0, 'Color',C(i,:), ...
        'HandleVisibility','off'); % Analytical (line)

    plot(Gamma_vec(mkIdx), op_sim(mkIdx), MK{i}, ...
        'MarkerSize',6, ...
        'MarkerEdgeColor',C(i,:), ...
        'MarkerFaceColor',[1 1 1], ...
        'LineStyle','none', ...
        'LineWidth',1.2, ...
        'HandleVisibility','off'); % Simulation (markers)

    % ---------- Dummy legend handle ----------
    hLeg(i) = plot(nan,nan,'-', 'Color',C(i,:), 'LineWidth',2.0, ...
        'Marker',MK{i}, 'MarkerSize',6, ...
        'MarkerEdgeColor',C(i,:), 'MarkerFaceColor',[1 1 1], ...
        'DisplayName',sprintf('Curve %d', i));
end

% ---------------- Axes/labels/legend ----------------
grid on; box on;
xlabel('\Gamma (SNR threshold)');
ylabel('Outage Probability (OP)');
title('Outage Probability — Generalized-Gamma Fading (3 Curves)');
legend(hLeg,'Location','southeast');
xlim([Gamma_vec(1) Gamma_vec(end)]); ylim([0 1]);

end
