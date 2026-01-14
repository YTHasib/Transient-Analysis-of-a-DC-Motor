function dy = dcmotorcase2(~, y)
    % Motor Parameters
    R = 0.05;
    L = 0.006;
    V_a = 50;
    G = 0.0621;
    J = 1;
    Torque_load = 0;

    % ODE System
    dy = zeros(2,1);
    dy(1) = (V_a - y(1)*R - G*y(2)*y(1)) / L;
    dy(2) = (G * y(1)^2) / J - Torque_load / J;
end


% Solve ODE using ode45
[t, Y] = ode45(@dcmotorcase2, [0 10], [0 0]);

% Plot Armature Current and Angular Velocity
figure(1)

subplot(2,1,1);
plot(t, Y(:,1), 'b', 'LineWidth', 1.5)
grid on;
xlabel('Time (s)');
ylabel('Armature Current (A)');
title('Armature Current vs Time');

subplot(2,1,2);
plot(t, Y(:,2), 'r', 'LineWidth', 1.5)
grid on;
xlabel('Time (s)');
ylabel('Angular Velocity (rad/sec)');
title('Angular Velocity vs Time');

% Torque vs Rotational Speed Plot
a = [27.57 19.26 15.58 13.38 11.89 10.78];
b = [50 100 150 200 250 300];

figure(2) % Use a new figure
plot(a, b, 'ko-', 'LineWidth', 1.5)
grid on;
xlabel('Rotational Speed (rad/sec)');
ylabel('Load Torque (Nm)');
title('Steady-State Load Torque vs Rotational Speed');
