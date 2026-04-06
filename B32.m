x = -5:0.05:5;
y = -5:0.05:5;
[X, Y] = meshgrid(x, y);

[phi, r] = cart2pol(X, Y);

E0 = 2;
w = 1.2;

m_values = [-1, 0, 1, 2];

for k = 1:4
    m = m_values(k);
    
    % Tính E(x,y)
    E = E0 * sqrt(2/(pi*factorial(abs(m)))) .* ...
        ((sqrt(2)*r/w).^abs(m)) .* ...
        exp(-(r.^2)/(w^2) + 1i*m*phi);
    
    % ===== Vẽ module =====
    figure;
    surf(X, Y, abs(E));
    title(['Module |E| với m = ', num2str(m)]);
    xlabel('x'); ylabel('y'); zlabel('|E|');
    shading interp; colorbar;
    
    % ===== Vẽ pha =====
    figure;
    surf(X, Y, angle(E));
    title(['Pha của E với m = ', num2str(m)]);
    xlabel('x'); ylabel('y'); zlabel('Phase');
    shading interp; colorbar;
end