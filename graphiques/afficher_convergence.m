function afficher_convergence(historique)

    % Extraction des donnees
    iterations = historique(:, 1);
    valeurs = historique(:, 2);
    erreurs = historique(:, 3);

    % Graphique des valeurs propres
    figure("Name", "Convergence de la valeur propre");

    plot(iterations, real(valeurs), "b-o", ...
        "LineWidth", 2, "MarkerSize", 4);

    grid on;

    xlabel("Nombre d'iterations");
    ylabel("Valeur propre estimee");

    title("Evolution de la valeur propre dominante");

    % Graphique des erreurs
    figure("Name", "Evolution de l'erreur");

    semilogy(iterations, max(erreurs, realmin), "r-o", ...
        "LineWidth", 2, "MarkerSize", 4);

    grid on;

    xlabel("Nombre d'iterations");
    ylabel("Residu numerique");

    title("Convergence de la methode de la puissance");

end