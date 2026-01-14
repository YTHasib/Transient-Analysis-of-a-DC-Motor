function dy = Task5_case1(~, y)
    % Before Open Circuit (R_f = 240)
    Rf = 240/10000;
    Rxf = 0;
    Lf = 125;
    La = 0.012;
    Ra = 0.6;
    Rxa = 0;
    G = 1.8;
    v_a = 240;
    v_f = 240;
    J = 1;
    Torq_load = 100; 

    % ODE System
    dy = zeros(3,1);
    dy(1) = v_f/Lf - y(1)*(Rf+Rxf)/Lf; % Field current i_f
    dy(2) = v_a/La - y(2)*(Ra+Rxa)/La - G*y(1)*y(3)/La; % Armature current i_a
    dy(3) = G*y(1)*y(2)/J - Torq_load/J; % Angular velocity w_m
end

function dy = Task5_case2(~, y)
    % After Open Circuit (R_f = 5000)
    Rf = 5000;
    Rxf = 0;
    Lf = 125;
    La = 0.012;
    Ra = 0.6;
    Rxa = 0;
    G = 1.8;
    v_a = 240;
    v_f = 240;
    J = 1;
    Torq_load = 100;

    % ODE System
    dy = zeros(3,1);
    dy(1) = v_f/Lf - y(1)*(Rf+Rxf)/Lf; % Field current i_f
    dy(2) = v_a/La - y(2)*(Ra+Rxa)/La - G*y(1)*y(3)/La; % Armature current i_a
    dy(3) = G*y(1)*y(2)/J - Torq_load/J; % Angular velocity w_m
end

% Solve ODE for Before Open Circuit (Rf = 240)
[t1, Y1] = ode45(@Task5_case1, [0 10], [0 0 0]);
i_f1 = Y1(:,1);
i_a1 = Y1(:,2);
w_m1 = Y1(:,3);

% Solve ODE for After Open Circuit (Rf = 5000)
[t2, Y2] = ode45(@Task5_case2, [0 10], [0 0 0]);
i_f2 = Y2(:,1);
i_a2 = Y2(:,2);
w_m2 = Y2(:,3);

% Plot Before Open Circuit
figure(1);
subplot(3,1,1);
plot(t1, i_a1, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Armature Current (A)');
title('Armature Current Before Open Circuit');

subplot(3,1,2);
plot(t1, i_f1, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Field Current (A)');
title('Field Current Before Open Circuit');

subplot(3,1,3);
plot(t1, w_m1, 'g', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/sec)');
title('Angular Velocity Before Open Circuit');

% Plot After Open Circuit
figure(2);
subplot(3,1,1);
plot(t2, i_a2, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Armature Current (A)');
title('Armature Current After Open Circuit');

subplot(3,1,2);
plot(t2, i_f2, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Field Current (A)');
title('Field Current After Open Circuit');

subplot(3,1,3);
plot(t2, w_m2, 'g', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/sec)');
title('Angular Velocity After Open Circuit');
