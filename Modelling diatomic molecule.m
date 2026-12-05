%% Diatomic Molecule as Coupled Oscillators
clc; clear; close all;

% Parameters
m1 = 1.0;      % mass of atom 1
m2 = 1.0;      % mass of atom 2
k  = 10.0;     % spring constant of bond

%% Mass and stiffness matrices
M = [m1 0;
     0  m2];

K = [ k -k;
     -k  k];

%% Normal mode analysis
% Solve generalized eigenvalue problem
[V, D] = eig(K, M);

% Natural frequencies
omega = sqrt(diag(D));

disp('Natural frequencies (rad/s):');
disp(omega);

disp('Normal mode eigenvectors:');
disp(V);

%% Time evolution
t = linspace(0, 10, 1000);

% Choose one mode (2nd column = vibration mode)
mode_num = 2;
A = V(:, mode_num);

x1 = A(1) * cos(omega(mode_num)*t);
x2 = A(2) * cos(omega(mode_num)*t);


%% Initial positions for translational mode
C1 = -1; C2 = 1;

% Common translational velocity
D = 0.3;

% Translational mode motion
x1t = C1 + D*t;
x2t = C2 + D*t;

%% Plot motion
figure;
grid on;
subplot(2,1,1);
plot(t, x1t, 'b-', 'LineWidth', 1.5);
hold on;
plot(t, x2t, 'r-',  'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Position');
legend('Atom 1','Atom 2');
title('Translational Mode of Diatomic Molecule');



subplot(2,1,2);
grid on;
plot(t, x1, 'b-',  'LineWidth', 1.5);
hold on;
plot(t, x2,'r-', 'LineWidth', 1.5);
xlabel('Time (s)');
ylabel('Displacement');
legend('Atom 1', 'Atom 2');
title('Vibrational Mode');

