function dy = dcmotorcase1(t, y)
    % Motor Parameters
    Rf = 240;
    Rxf = 0;
    Lf = 100;
    La = 0.012;
    Ra = 0.6;
    Rxa = 0;
    V_a = 240;
    V_f = 240;
    G = 1.8;
    J = 1;
    Torque_load = 250;

    % ODE System
    dy = zeros(3,1);
    dy(1) = V_f/Lf - y(1)*(Rf + Rxf)/Lf;
    dy(2) = V_a/La - y(2)*(Ra + Rxa)/La - G*y(1)*y(3)/La;
    dy(3) = G*y(1)*y(2)/J - Torque_load/J;
end

% Solving the ODE System Using ode45
[t, Y] = ode45(@dcmotorcase1, [0 10], [0 0 0]);

% Plot Field Current, Armature Current, and Angular Velocity
figure(1)
subplot(3,1,1);
plot(t, Y(:,1), 'b', 'LineWidth', 1.5)
grid on;
xlabel('Time (s)');
ylabel('Field Current (A)');
title('Field Current vs Time');

subplot(3,1,2);
plot(t, Y(:,2), 'r', 'LineWidth', 1.5)
grid on;
xlabel('Time (s)');
ylabel('Armature Current (A)');
title('Armature Current vs Time');

subplot(3,1,3);
plot(t, Y(:,3), 'g', 'LineWidth', 1.5)
grid on;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/sec)');
title('Angular Velocity vs Time');

% Torque vs Rotational Speed Plot
speed = [133.3 124.1 114.8 105.6 96.3 87.4];
torque = 0:50:250;
figure(2) % Use a new figure for this plot
plot(speed, torque, 'ko-', 'LineWidth', 1.5)
grid on;
xlabel('Rotational Speed (rad/sec)');
ylabel('Load Torque (Nm)');
title('Steady-State Load Torque vs Rotational Speed');
