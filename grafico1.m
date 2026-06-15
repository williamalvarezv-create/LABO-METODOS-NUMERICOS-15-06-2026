

clear; clc; close all;

% --- Parámetros del problema ---
mu = 1.5;           % Coeficiente de amortiguamiento no lineal
t0 = 0;             % Tiempo inicial (s)
tf = 20;            % Tiempo final (s)
h = 0.05;           % Tamaño de paso (s)


Y0 = [2.0; 0.0]; 

% --- Creación de los vectores de tiempo y solución ---
t = t0:h:tf;
N = length(t);
Y = zeros(2, N);    % Matriz para almacenar las soluciones
Y(:, 1) = Y0;       % Asignar condición inicial

% --- Definición de las funciones del sistema (EDOs de primer orden) ---
f = @(t, Y) [ Y(2); ...
              mu * (1 - Y(1)^2) * Y(2) - Y(1) ];

for i = 1:(N-1)
    ti = t(i);
    Yi = Y(:, i);
    
    k1 = f(ti,       Yi);
    k2 = f(ti + h/2, Yi + (h/2)*k1);
    k3 = f(ti + h/2, Yi + (h/2)*k2);
    k4 = f(ti + h,   Yi + h*k3);
    
    Y(:, i+1) = Yi + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
end

x = Y(1, :); % Desplazamiento
v = Y(2, :); % Velocidad


figure('Name', 'Evolución Temporal del Sistema', 'NumberTitle', 'off');
plot(t, x, 'b-', 'LineWidth', 2); hold on;
plot(t, v, 'r--', 'LineWidth', 2);

% Personalización de la gráfica
grid on;
xlabel('Tiempo (s)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Amplitud', 'FontSize', 12, 'FontWeight', 'bold');
title('Evolución Temporal: Desplazamiento $x(t)$ y Velocidad $v(t)$', ...
      'Interpreter', 'latex', 'FontSize', 14);
legend({'Desplazamiento x(t)', 'Velocidad v(t)'}, 'FontSize', 11, 'Location', 'best');

% Ajustes estéticos adicionales
set(gca, 'FontSize', 10);