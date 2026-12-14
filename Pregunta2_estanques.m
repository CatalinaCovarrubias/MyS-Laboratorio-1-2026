%% 1. Modelo en espacio de estados
% Estados y salidas: h1 y h2 (m). Entrada: caudal u (m^3/s).
A = [-0.50  0.25;
    0.50 -1.00];
B = [0.5; 0];
C = eye(2);
D = zeros(2, 1);

estanques = ss(A, B, C, D);

%% 2. Simular desde niveles iniciales nulos
t = (0:0.05:25)';
h0 = [0; 0];

[h_escalon, t_escalon] = step(estanques, t);     % Escalón de 1 m^3/s
[h_impulso, t_impulso] = impulse(estanques, t); % Impulso unitario

u = 2*sin(0.4*t) + 2.5;
[h_variable, t_variable] = lsim(estanques, u, t, h0);

%% 3. Graficar los dos niveles para cada entrada
figura = figure('Name', 'Pregunta 2 - Estanques', 'Color', 'w', ...
    'Position', [100 100 850 740]);

tiempos = {t_escalon, t_impulso, t_variable};
alturas = {h_escalon, h_impulso, h_variable};
titulos = {'Escalón de 1 m^3/s', 'Impulso unitario', 'Caudal variable'};

for k = 1:3
    subplot(3, 1, k);
    plot(tiempos{k}, alturas{k}, 'LineWidth', 1.5);
    grid on;
    xlim([0 25]);
    xlabel('Tiempo [s]');
    ylabel('Nivel [m]');
    title(titulos{k});
    legend('Estanque 1: h_1', 'Estanque 2: h_2', 'Location', 'best');
end

%% 4. Guardar la figura para el informe
print(figura, 'Pregunta2_Estanques.png', '-dpng', '-r300');