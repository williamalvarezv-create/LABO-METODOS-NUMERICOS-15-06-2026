% 1. Definir el nombre del archivo
archivo = 'C:\Users\CISCO PC-11\Downloads\200 participant collected data_N.xlsx'; 

% 2. Definir el rango total (Desde los títulos en A1 hasta el último dato en K201)
rango = 'A1:K201';

% 3. Leer la tabla
% Usamos 'preserve' para que no altere nombres de variables (como espacios o guiones)
datos = readtable(archivo, 'Range', rango, 'VariableNamingRule', 'preserve');

% 4. Verificación rápida
fprintf('Se han cargado %d parámetros y %d filas de datos.\n', width(datos), height(datos));
%head(datos) % Muestra las primeras 8 filas

openvar('datos')

datos.Gender = double(strcmp(datos.Gender, 'Male'));

datos.Properties.VariableNames{'Height (cm) (average of 3 measurments)'} = 'Height';
datos.Properties.VariableNames{'Weight (kg) (average of 3 measurements)'} = 'Weight';

% 2. Ahora la fórmula es mucho más sencilla de escribir
modeloArbol = fitctree(datos, 'Gender ~ Height + Weight');

% 3 Visualizar el árbol
view(modeloArbol, 'Mode', 'graph');

% Separar los datos por género
hombres = datos(datos.Gender == 1, :);
mujeres = datos(datos.Gender == 0, :);

% Crear la figura
figure;
hold on;

% Graficar usando la columna específica de la tabla
% Usamos: 'Weight' y 'Height'
scatter(hombres.('Weight'), hombres.('Height'), 40, 'b', 'filled');
scatter(mujeres.('Weight'), mujeres.('Height'), 40, 'r', 'filled');

% Etiquetas y leyenda
xlabel('Peso (kg)');
ylabel('Talla (cm)');
title('Relación Peso vs Talla por Género');
legend('Hombres (1)', 'Mujeres (0)');
grid on;

hold off;

% clc