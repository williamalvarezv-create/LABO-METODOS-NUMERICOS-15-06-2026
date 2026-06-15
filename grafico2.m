
clear; clc; close all;

mu = 1.5;           
t0 = 0;             
tf = 20;           
h = 0.05;           

Y0 = [2.0; 0.0]; 


t = t0:h:tf;
N = length(t);
Y = zeros(2, N);    
Y(:, 1) = Y0;       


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

% --- 6. Extracción de resultados ---
x = Y(1, :); % Vector de Desplazamiento
v = Y(2, :); % Vector de Velocidad

figure('Name', 'Gráfica 2: Espacio de Fases', 'NumberTitle', 'off');

% Graficar la trayectoria del sistema
plot(x, v, 'm-', 'LineWidth', 2); hold on;

% Resaltar con un punto verde la condición inicial (t = 0)
plot(x(1), v(1), 'go', 'MarkerSize', 9, 'MarkerFaceColor', 'g'); 

grid on;
axis equal; % Crucial para observar la forma real del ciclo límite sin distorsión
xlabel('Desplazamiento x(t)', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Velocidad v(t)', 'FontSize', 12, 'FontWeight', 'bold');
title('Espacio de Fases: Ciclo Límite Estructural ($x$ vs $v$)', ...
      'Interpreter', 'latex', 'FontSize', 14);
legend({'Trayectoria (Fases)', 'Condición Inicial (x_0=2, v_0=0)'}, ...
       'FontSize', 11, 'Location', 'best');
set(gca, 'FontSize', 10);