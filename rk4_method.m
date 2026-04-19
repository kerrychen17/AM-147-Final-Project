function [t, y] = rk4_method(f, tspan, y0, dt)
%RK4_METHOD 

    t = (tspan(1):dt:tspan(2)).';
    N = numel(t);
    n = numel(y0);

    y = zeros(N, n);
    y(1,:) = y0(:).';

    for k = 1:N-1
        tk = t(k);
        yk = y(k,:).';

        S1 = f(tk,          yk);
        S2 = f(tk + dt/2,   yk + (dt/2)*S1);
        S3 = f(tk + dt/2,   yk + (dt/2)*S2);
        S4 = f(tk + dt,     yk + dt*S3);

        y(k+1,:) = (yk + (dt/6)*(S1 + 2*S2 + 2*S3 + S4)).';
    end
end
