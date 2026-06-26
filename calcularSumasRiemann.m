function [sumaInf, sumaSup, xBordes, yInf, ySup] = calcularSumasRiemann(f, a, b, n)
    % Ancho de cada subintervalo
    dx = (b - a) / n;
    % Puntos que dividen el intervalo
    xBordes = linspace(a, b, n + 1);
    % Vectores para almacenar mínimos y máximos
    yInf = zeros(1, n);
    ySup = zeros(1, n);
    % Recorrer cada subintervalo
    for i = 1:n
        % Extremos del subintervalo
        xInicio = xBordes(i);
        xFin = xBordes(i + 1);
        % Generar puntos dentro del subintervalo
        x = linspace(xInicio, xFin, 100);
        % Evaluar la función
        y = f(x);
        % Guardar el mínimo y el máximo
        yInf(i) = min(y);
        ySup(i) = max(y);
    end
    % Calcular las áreas aproximadas
    sumaInf = sum(yInf) * dx;
    sumaSup = sum(ySup) * dx;
end