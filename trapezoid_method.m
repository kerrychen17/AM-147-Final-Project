function [t, y] = trapezoid_method(f, tspan, y0, dt)
%Trap method 

% euler  y^(0)_{n+1} = y_n + dt*f(t_n, y_n)

% and y_{n+1} = y_n + dt/2 * [f(t_n,y_n) + f(t_{n+1},y^(0)_{n+1})]

    t = (tspan(1):dt:tspan(2)).';
    N = numel(t);
    n = numel(y0);

    y = zeros(N, n);

    y(1,:) = y0(:).';

    for k = 1:N-1
        yk = y(k,:).';
        fk = f(t(k), yk);

        y_pred = yk + dt*fk; % 
        y_corr = yk + 0.5*dt*(fk + f(t(k+1), y_pred));

        y(k+1,:) = y_corr.';
    end
end
