% fig_OP_Nakagami_threecurves_groupedlegend.m
% Outage Probability (OP) under Nakagami-m fading
% Three distinct curves, each showing Analytical (line) + Simulation (markers).
% Legend shows only three entries (Curve 1/2/3).

function fig_OP_Nakagami_threecurves_groupedlegend
clear; clc; rng(404);

% ---------------- Threshold vector ----------------
Gamma_vec = linspace(0, 25, 200);

% ---------------- Define THREE parameter sets (m, Omega) ----------------
P = [ ...
    2.2,  8.0;   % Curve 1
    3.0, 10.0;   % Curve 2
    1.5,  6.5];  % Curve 3
nCurves = size(P,1);

% ---------------- Monte Carlo sample size ----------------
Nmc = 5e5;

% ---------------- Visual styling ----------------
C  = [0.00 0.45 0.74;   % blue   (Curve 1)
      0.85 0.33 0.10;   % red    (Curve 2)
      0.00 0.60 0.00];  % green  (Curve 3)
MK = {'o','s','^'};     % marker styles
mkIdx = 1:10:numel(Gamma_vec);

figure('Name','OP (Nakagami): 3 Curves (Analytical + Simulation)','Color','w'); hold on;

% Dummy handles for legend
hLeg = gobjects(nCurves,1);

for i = 1:nCurves
    m     = P(i,1);
    Omega = P(i,2);
    theta = Omega / m;   % scale param for Gamma distribution

    % ---------- Analytical OP (CDF of Gamma) ----------
    op_ana = gammainc( (m/Omega).*Gamma_vec , m, 'lower' );

    % ---------- Simulation ----------
    snr = gamrnd(m, theta, [Nmc,1]); % Nakagami-m SNR samples
    op_sim = arrayfun(@(thr) mean(snr < thr), Gamma_vec);

    % ---------- Plot (hidden from legend) ----------
    plot(Gamma_vec, op_ana, '-', 'LineWidth',2.0, 'Color',C(i,:), ...
        'HandleVisibility','off'); % Analytical

    plot(Gamma_vec(mkIdx), op_sim(mkIdx), MK{i}, ...
        'MarkerSize',6, ...
        'MarkerEdgeColor',C(i,:), ...
        'MarkerFaceColor',[1 1 1], ...
        'LineStyle','none', ...
        'LineWidth',1.2, ...
        'HandleVisibility','off'); % Simulation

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
title('Outage Probability — Nakagami-m (3 Curves)');
legend(hLeg,'Location','southeast');
xlim([Gamma_vec(1) Gamma_vec(end)]); ylim([0 1]);

end
