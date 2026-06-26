function grafica(ax, f, a, b, xBordes, yInf, ySup, tipoSuma)

    cla(ax);
    hold(ax, 'on');
    grid(ax, 'on');

    n = length(xBordes) - 1;

    % Área exacta
    xExacta = linspace(a, b, 200);
    fill(ax, [a xExacta b], [0 f(xExacta) 0], [0.9 0.9 0.9], 'EdgeColor', 'none');

    % Control de qué dibujar
    dibujarInf = strcmp(tipoSuma, 'Suma Inferior') || strcmp(tipoSuma, 'Ambas');
    dibujarSup = strcmp(tipoSuma, 'Suma Superior') || strcmp(tipoSuma, 'Ambas');

    % Transparencias
    alphaInf = 0.35;
    alphaSup = 0.35;

    if strcmp(tipoSuma, 'Ambas')
        alphaSup = 0.15;
    end

    % Rectángulos inferiores
    if dibujarInf
        for i = 1:n
            patch(ax, ...
                [xBordes(i) xBordes(i+1) xBordes(i+1) xBordes(i)], ...
                [0 0 yInf(i) yInf(i)], ...
                [0 0.45 0.74], ...
                'FaceAlpha', alphaInf, ...
                'EdgeColor', [0 0.2 0.6]);
        end
    end

    % Rectángulos superiores
    if dibujarSup
        for i = 1:n
            patch(ax, ...
                [xBordes(i) xBordes(i+1) xBordes(i+1) xBordes(i)], ...
                [0 0 ySup(i) ySup(i)], ...
                [0.85 0.33 0.1], ...
                'FaceAlpha', alphaSup, ...
                'EdgeColor', [0.6 0.1 0]);
        end
    end

    % Función
    margen = (b - a) * 0.15;
    xGrafica = linspace(a - margen, b + margen, 300);
    plot(ax, xGrafica, f(xGrafica), 'Color', [0.1 0.6 0.1], 'LineWidth', 2.5);

    title(ax, 'Aproximación del Área bajo la Curva');
    ax.XAxisLocation = 'origin';
    ax.YAxisLocation = 'origin';

    hold(ax, 'off');
end