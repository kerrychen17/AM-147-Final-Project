function animate_double_pendulum(t, y, params, titleStr, skip)

    if nargin < 5
        skip = 1;
    end

    L1 = params.L1;
    L2 = params.L2;

    theta1 = y(:,1);
    theta2 = y(:,3);

    x1 = L1*sin(theta1);
    y1 = -L1*cos(theta1);
    x2 = x1 + L2*sin(theta2);
    y2 = y1 - L2*cos(theta2);

    lim = 1.1*(L1 + L2);

    figure('Color','w','Name','Double Pendulum Animation');
    axis equal;
    xlim([-lim lim]);
    ylim([-lim 0.2]);
    grid on;
    hold on;

    xlabel('$x$ (m)', 'Interpreter','latex', 'FontSize',14);
    ylabel('$y$ (m)', 'Interpreter','latex', 'FontSize',14);
    title(titleStr, 'Interpreter','latex', 'FontSize',14);

    % Pivot
    plot(0, 0, 'ks', 'MarkerFaceColor','k', 'MarkerSize',8);

    % Initial graphics
    rod1_h  = line([0 x1(1)], [0 y1(1)], 'Color','b', 'LineWidth',2);
    rod2_h  = line([x1(1) x2(1)], [y1(1) y2(1)], 'Color','r', 'LineWidth',2);
    mass1_h = plot(x1(1), y1(1), 'bo', 'MarkerFaceColor','b', 'MarkerSize',10);
    mass2_h = plot(x2(1), y2(1), 'ro', 'MarkerFaceColor','r', 'MarkerSize',10);

    % Trail idea borrowed from Tre's style, but cleaned up
    trail_h = animatedline('Color',[0.85 0.4 0.4], 'LineStyle','-', 'LineWidth',0.8, ...
                           'MaximumNumPoints', 250);

    time_h = text(-0.95*lim, 0.1, sprintf('t = %.2f s', t(1)), ...
                  'FontSize',11, 'FontWeight','bold');

    for k = 1:skip:length(t)
        set(rod1_h,  'XData',[0 x1(k)],       'YData',[0 y1(k)]);
        set(rod2_h,  'XData',[x1(k) x2(k)],   'YData',[y1(k) y2(k)]);
        set(mass1_h, 'XData',x1(k),           'YData',y1(k));
        set(mass2_h, 'XData',x2(k),           'YData',y2(k));

        addpoints(trail_h, x2(k), y2(k));
        set(time_h, 'String', sprintf('t = %.2f s', t(k)));

        drawnow limitrate;
    end
end