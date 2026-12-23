% Steady 1-D tritium diffusion through a wall with temperature gradient
% (illustrative – not a full fuel-cycle model)
clear; clc; close all;

L = 0.005;          % wall thickness [m]
nx = 50;
x = linspace(0, L, nx);

T = 800 - 300*(x/L);               % linear T drop [K]
D0 = 1e-7;  Ed = 0.5;              % diffusivity pre-factor & activation energy [eV]
kB = 8.617e-5;
D = D0 * exp(-Ed./(kB*T));         % D(T)

% Simple finite-difference steady diffusion (no trapping)
% d/dx (D dC/dx) = 0
A = zeros(nx); b = zeros(nx,1);
for i = 2:nx-1
    Dm = 0.5*(D(i)+D(i-1));
    Dp = 0.5*(D(i)+D(i+1));
    dx = x(2)-x(1);
    A(i,i-1) = Dm/dx^2;
    A(i,i+1) = Dp/dx^2;
    A(i,i)   = -(Dm+Dp)/dx^2;
end
% BCs: fixed concentration on plasma side, zero on coolant side
A(1,1) = 1; b(1) = 1e22;           % atoms/m³
A(end,end) = 1; b(end) = 0;

C = A\b;

figure;
yyaxis left;  plot(x*1000, C, 'b-', 'LineWidth', 2); ylabel('Tritium concentration [m^{-3}]');
yyaxis right; plot(x*1000, T, 'r--', 'LineWidth', 1.5); ylabel('Temperature [K]');
xlabel('Distance through wall [mm]');
title('Illustrative tritium diffusion under a temperature gradient');
grid on;