function fig_SOP_threecurves_basic
% Plots 3 SOP curves (GG/GG). Each curve = analytical (line) + simulation (markers).
% No legend/grouping/handle tricks. Edit legend from Property Editor.

clear; clc; rng(777);

% X-axis
Rs_vec = linspace(0, 3, 41);

% Parameter sets: [mb, betab, Omegab, me, betae, Omegae]
P = [ 2.0, 1.30,  8.0,   1.6, 0.90,  6.0;   % Curve 1
      2.5, 1.10, 10.0,   1.8, 1.20,  7.5;   % Curve 2
      1.8, 1.60,  7.0,   1.4, 0.80,  5.5];  % Curve 3
nCurves = size(P,1);

% Monte Carlo
Nmc = 5e5;

% Visual styles (colors/markers)
C  = [0.00 0.45 0.74;
      0.85 0.33 0.10;
      0.00 0.60 0.00];
MK = {'o','s','^'};
mkIdx = 1:3:numel(Rs_vec);

figure('Name','SOP (GG/GG): Basic','Color','w'); hold on; box on; grid on;
xlabel('R_s^{th} (bits/s/Hz)');
ylabel('Secrecy Outage Probability (SOP)');
title('SOP — GG/GG: analytical (line) + simulation (markers)');

for i = 1:nCurves
    mb = P(i,1); betab = P(i,2); Omegab = P(i,3);
    me = P(i,4); betae = P(i,5); Omegae = P(i,6);

    % Bob CDF (GG)
    Fb = @(x) gammainc( (x./Omegab).^betab , mb, 'lower' );

    % Analytical via Gauss–Laguerre (U ~ Gamma(me,1))
    [xL, wL] = gauss_laguerre_alpha(32, me-1);
    scale = 1 / gamma(me);
    sop_ana = zeros(size(Rs_vec));
    for j = 1:numel(Rs_vec)
        T = 2.^Rs_vec(j) - 1;
        gvals = Fb( T * (1 + Omegae * (xL.^(1/betae)) ) );
        sop_ana(j) = scale * sum( wL .* gvals );
    end

    % Simulation (GG)
    ge = gg_rnd(me, betae, Omegae, Nmc);
    gb = gg_rnd(mb, betab, Omegab, Nmc);
    sop_sim = arrayfun(@(Rs) mean( log2((1+gb)./(1+ge)) < Rs ), Rs_vec);

    % Plot: analytical line (visible), simulation markers (visible)
    plot(Rs_vec, sop_ana, '-', 'LineWidth', 2.0, 'Color', C(i,:));
    plot(Rs_vec(mkIdx), sop_sim(mkIdx), MK{i}, ...
        'MarkerSize', 6, 'MarkerEdgeColor', C(i,:), ...
        'MarkerFaceColor', [1 1 1], 'LineStyle', 'none', 'LineWidth', 1.2);
end

xlim([Rs_vec(1) Rs_vec(end)]); ylim([0 1]);
end

% ----------------- helpers -----------------
function x = gg_rnd(m, beta, Omega, N)
% GG SNR sampler: if U ~ Gamma(m,1), then X = Omega * U^(1/beta)
    U = gamrnd(m, 1, [N,1]);
    x = Omega .* (U .^ (1/beta));
end

function [x, w] = gauss_laguerre_alpha(N, alpha)
% nodes/weights for ∫_0^∞ x^{alpha} e^{-x} f(x) dx, alpha>-1
    if alpha <= -1, error('alpha must be > -1'); end
    n  = (0:N-1).';
    a  = 2*n + 1 + alpha;
    b  = sqrt( n(2:end) .* (n(2:end) + alpha) );
    J  = diag(a) + diag(b,1) + diag(b,-1);
    [V, D] = eig(J);
    [x, idx] = sort(diag(D));
    V = V(:, idx);
    w = gamma(alpha + 1) * (V(1,:)').^2;
end
