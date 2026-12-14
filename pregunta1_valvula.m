%% Modelo de la válvula en espacio de estados
% Ecuación: 3*y'' + 6*y' + 15*y = 30*u
% Estados: x1 = y, x2 = y'

A = [0 1; -5 -2];
B = [0; 10];
C = [1 0];
D = 0;

sistema = ss(A, B, C, D);

t = (0:0.01:10)';
x0 = [-2; 4];
u = ones(size(t));  % Escalón unitario

%% Respuestas simuladas en MATLAB
y_renc_sim  = initial(sistema, x0, t);  % Entrada cero
y_resc_sim  = step(sistema, t);         % Estado inicial cero
y_total_sim = lsim(sistema, u, t, x0);  % Escalón y estado inicial x0

%% Respuestas teóricas obtenidas con Laplace
y_renc_teo  = exp(-t) .* (-2*cos(2*t) + sin(2*t));
y_resc_teo  = 2 - exp(-t) .* (2*cos(2*t) + sin(2*t));
y_total_teo = 2 - 4*exp(-t) .* cos(2*t);

%% Dibujar los tres gráficos
teoricas = [y_renc_teo, y_resc_teo, y_total_teo];
simuladas = [y_renc_sim, y_resc_sim, y_total_sim];
titulos = {'RENC', 'RESC', 'Respuesta total'};

% Mostrar un marcador cada 25 muestras para distinguir las dos curvas.
muestras = 1:25:numel(t);

figura = figure('Name', 'Respuestas de la válvula', 'Color', 'w');

for k = 1:3
    subplot(3, 1, k);

    plot(t, teoricas(:, k), 'b-', 'LineWidth', 1.5);
    hold on;
    plot(t(muestras), simuladas(muestras, k), 'ro', 'MarkerSize', 4);
    hold off;

    grid on;
    title(titulos{k});
    xlabel('Tiempo [s]');
    ylabel('Desviación angular y(t)');
    legend('Teórica (Laplace)', 'Simulada (MATLAB)', 'Location', 'best');
end

%% Guardar la figura para el informe
print(figura, 'Pregunta1_Comparacion.png', '-dpng', '-r300');