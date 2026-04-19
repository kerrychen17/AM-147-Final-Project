function dydt = double_pendulum_ode(~, y, params)
%double pendulum 
% we are changing 2nd order to 1st 


    theta1 = y(1);
    omega1 = y(2);
    theta2 = y(3);
    omega2 = y(4);

    g  = params.g;
    m1 = params.m1;
    m2 = params.m2;
    L1 = params.L1;
    L2 = params.L2;

    delta = theta1 - theta2;
    den   = 2*m1 + m2 - m2*cos(2*theta1 - 2*theta2);

    theta1_ddot = ( ...
        -g*(2*m1 + m2)*sin(theta1) ...
        -m2*g*sin(theta1 - 2*theta2) ...
        -2*sin(delta)*m2*(omega2^2*L2 + omega1^2*L1*cos(delta)) ...
        ) / (L1*den);

    theta2_ddot = ( ...
        2*sin(delta)*( ...
            omega1^2*L1*(m1 + m2) ...
            + g*(m1 + m2)*cos(theta1) ...
            + omega2^2*L2*m2*cos(delta) ...
        ) ...
        ) / (L2*den);

    dydt = [omega1; theta1_ddot; omega2; theta2_ddot];
end

