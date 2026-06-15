% =========================================================================
% TAREA - LABORATORIO: Ecuación de van der Pol (Estructuras / Sismos)
% Método de Resolución: Runge-Kutta de 4to Orden (RK4)
% Entregables: Gráfica 1, Gráfica 2 y Tabla de Datos en Consola
% =========================================================================

clear; clc; close all;

% --- 1. Parámetros del problema ---
mu = 1.5;           % Coeficiente de amortiguamiento no lineal
t0 = 0;             % Tiempo inicial (s)
tf = 20;            % Tiempo final (s)
h = 0.05;           % Tamaño de paso (s)

% --- 2. Condiciones iniciales ---
% Y(1) es el desplazamiento (x), Y(2) es la velocidad (v)
Y0 = [2.0; 0.0]; 

% --- 3. Creación de los vectores de tiempo y solución ---
t = t0:h:tf;
N = length(t);
Y = zeros(2, N);    % Matriz para almacenar las soluciones
Y(:, 1) = Y0;       % Asignar condición inicial

% --- 4. Definición del sistema de EDOs de primer orden ---
f = @(t, Y) [ Y(2); ...
              mu * (1 - Y(1)^2) * Y(2) - Y(1) ];

% --- 5. Algoritmo de Runge-Kutta de 4to Orden (RK4) ---
for i = 1:(N-1)
    ti = t(i);
    Yi = Y(:, i);
    
    k1 = f(ti,       Yi);
    k2 = f(ti + h/2, Yi + (h/2)*k1);
    k3 = f(ti + h/2, Yi + (h/2)*k2);
    k4 = f(ti + h,   Yi + h*k3);
    
    % Actualización del siguiente paso temporal
    Y(:, i+1) = Yi + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
end

% --- 6. Extracción de resultados ---
x = Y(1, :); % Vector de Desplazamiento
v = Y(2, :); % Vector de Velocidad


% =========================================================================
% --- ENTREGABLE IMPRESO: Tabla de datos en Consola ---
% =========================================================================
fprintf('\n==================================================================\n');
fprintf('         REGISTRO DE ITERACIONES - ECUACIÓN VAN DER POL           \n');
fprintf('==================================================================\n');
fprintf('%-12s %-12s %-18s %-18s\n', 'Iteración', 'Tiempo (s)', 'Desplazamiento (x)', 'Velocidad (v)');
fprintf('------------------------------------------------------------------\n');

% Imprimir las primeras 10 iteraciones (índices del 1 al 11 en MATLAB debido a t=0)
for i = 1:11
    fprintf('%-12d %-12.2f %-18.6f %-18.6f\n', i-1, t(i), x(i), v(i));
end

fprintf('------------------------------------------------------------------\n');
fprintf('... (iteraciones intermedias ocultas) ...\n');
fprintf('------------------------------------------------------------------\n');

% Imprimir el estado final (última iteración)
fprintf('%-12d %-12.2f %-18.6f %-18.6f\n', N-1, t(end), x(end), v(end));
fprintf('==================================================================\n\n');


% =========================================================================
% --- ENTREGABLE 1: Gráfica 1 - Evolución temporal de x(t) y v(t) ---
% =========================================================================
figure('Name', 'Gráfica 1: Evolución Temporal', 'NumberTitle', 'off');
plot(t, x, 'b-', 'LineWidth', 2); hold on;
plot(t, v, 'r--', 'LineWidth', 2);
grid on;
xlabel('Tiempo (s)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Amplitud', 'FontSize', 12, 'FontWeight', 'bold');
title('Evolución Temporal: Desplazamiento $x(t)$ y Velocidad $v(t)$', ...
      'Interpreter', 'latex', 'FontSize', 14);
legend({'Desplazamiento x(t)', 'Velocidad v(t)'}, 'FontSize', 11, 'Location', 'best');
set(gca, 'FontSize', 10);


% =========================================================================
% --- ENTREGABLE 2: Gráfica 2 - Diagrama de espacio de fases (x vs v) ---
% =========================================================================
figure('Name', 'Gráfica 2: Espacio de Fases', 'NumberTitle', 'off');
plot(x, v, 'm-', 'LineWidth', 2); hold on;
plot(x(1), v(1), 'go', 'MarkerSize', 9, 'MarkerFaceColor', 'g'); 
grid on;
axis equal; 
xlabel('Desplazamiento x(t)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Velocidad v(t)', 'FontSize', 12, 'FontWeight', 'bold');
title('Espacio de Fases: Ciclo Límite Estructural ($x$ vs $v$)', ...
      'Interpreter', 'latex', 'FontSize', 14);
legend({'Trayectoria (Fases)', 'Condición Inicial (x_0=2, v_0=0)'}, ...
       'FontSize', 11, 'Location', 'best');
set(gca, 'FontSize', 10);