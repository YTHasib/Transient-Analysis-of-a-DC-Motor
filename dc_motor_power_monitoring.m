function dy = dcmotorcase1(~, y)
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

% Solve ODE using ode45
[t, Y] = ode45(@dcmotorcase1, [0 5], [0 0 0]);

% Extract variables
i1 = Y(:,1);  % Field current
i2 = Y(:,2);  % Armature current
w_mechanical = Y(:,3);  % Angular velocity

% Motor Constants
G = 1.8;
Ra = 0.6;
Rf = 240;
V_a = 240;

% Mechanical Torque
T_mechanical = G * i1 .* i2;

% Power consumed in Armature Circuit
figure(1);
subplot(3,1,1);
Pa_resistive = Ra * i2 .* i2; % Power lost in resistance
plot(t, Pa_resistive, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('P_a (W)');
title('Power Consumed in Armature Circuit');

% Power consumed in Field Circuit
subplot(3,1,2);
Pf = Rf * i1 .* i1;
plot(t, Pf, 'r', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('P_f (W)');
title('Power Consumed in Field Circuit');

% Power used in mechanical work
subplot(3,1,3);
P_mechanical = T_mechanical .* w_mechanical;
plot(t, P_mechanical, 'g', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('P_m (W)');
title('Power Used in Mechanical Work');

% Total Power Consumed
Pca = Pa_resistive + P_mechanical;
figure(2);
plot(t, Pca, 'k', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Power Consumed (W)');
title('Total Power Consumed (Electrical + Mechanical)');

% Total Power Supplied by Armature Power Supply
P_supply = V_a * i2; % Power supplied by voltage source
figure(3);
plot(t, P_supply, 'm', 'LineWidth', 1.5);
grid on;
xlabel('Time (s)');
ylabel('Power Supplied (W)');
title('Total Power Supplied by Armature Power Supply');
