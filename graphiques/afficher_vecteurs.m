function afficher_vecteurs(A)

    if ~isequal(size(A), [2, 2])
        disp("La representation necessite une matrice 2x2.");
        return;
    end

    [V, D] = eig(A);

    if ~isreal(V) || ~isreal(D)
        disp("La representation necessite des vecteurs propres reels.");
        return;
    end

    figure("Name", "Representation des vecteurs propres");

    hold on;
    grid on;
    axis equal;

    couleurs = {"r", "b"};

    for i = 1:2

        quiver(0, 0, V(1,i), V(2,i), 0, ...
            couleurs{i}, "LineWidth", 2);

        text(V(1,i), V(2,i), ...
            sprintf("  V%d (lambda = %.4g)", i, D(i,i)));

    end

    xlabel("Axe X");
    ylabel("Axe Y");

    title("Representation geometrique des vecteurs propres");

    xlim([-1.5, 1.5]);
    ylim([-1.5, 1.5]);

    legend("Vecteur propre 1", "Vecteur propre 2");

    hold off;

end