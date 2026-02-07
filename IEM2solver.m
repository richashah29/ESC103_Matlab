function [t, x, y] = IEM2solver(A, x_0, xd_0, y_0, yd_0, T, N)
dt = T/N;
t = 0:dt:T;
SOL = NaN(4, length(t));
SOL(1,1) = x_0;
SOL(2, 1) = xd_0;
SOL(3, 1) = y_0;
SOL(4, 1) = yd_0;
for n = 2:length(t)
    SOL(: ,n) = SOL(:, n-1) + dt*A*SOL(: , n-1);
    SOL(: ,n) = SOL(:, n-1) + 0.5*dt*A*(SOL(: , n) + SOL(: , n-1));
end
x = SOL(1,:);
y = SOL(3,:);
end