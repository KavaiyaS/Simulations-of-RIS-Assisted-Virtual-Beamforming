function fig_OP_Naka_GG_basic
% fig_OP_Naka_GG_basic
% Plots ONLY TWO analytical OP curves:
%   - Nakagami-m
%   - Generalized-Gamma
% No legend/grouped handles. Add legend manually from Property Editor.

clear; clc;

% ---------------- Parameters ----------------
m_naka   = 2.5;   % Nakagami shape
Omega_na = 10;    % Nakagami average power

m_gg     = 1.8;   % GG shape
beta_gg  = 1.2;   % GG shape parameter
Omega_gg = 9.0;   % GG scale

Gamma_vec = linspace(0, 25, 200);   % SNR thresholds

% ---------------- Analytical OP ----------------
op_naka = gammainc( (m_naka/Omega_na) .* Gamma_vec , m_naka, 'lower' );
op_gg   = gammainc( (Gamma_vec./Omega_gg).^beta_gg , m_gg,   'lower' );

% ---------------- Plot ----------------
figure('Name','OP: Nakagami vs GG (basic)','Color','w'); 
hold on; grid on; box on;

plot(Gamma_vec, op_naka, '-',  'LineWidth', 2.0);   % Nakagami-m curve
plot(Gamma_vec, op_gg,   '--', 'LineWidth', 2.0);   % Generalized-Gamma curve

xlabel('\Gamma (SNR threshold)');
ylabel('Outage Probability (OP)');
title('Outage Probability — Nakagami-m vs Generalized-Gamma');

xlim([Gamma_vec(1) Gamma_vec(end)]);
ylim([0 1]);

end
