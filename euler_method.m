function [t, y] = euler_method(f, tspan, y0, dt)
% Euler Method 

    t = (tspan(1):dt:tspan(2)).';
    N = numel(t);
    n = numel(y0);

    y = zeros(N, n);
    y(1,:) = y0(:).';

    for k = 1:N-1
        yk = y(k,:).';
        y(k+1,:) = (yk + dt*f(t(k), yk)).';
    end
end
