function [lambda, V, iterations, erreur, temps, convergence, historique] = ...
    methode_puissance(A, tolerance, max_iterations)

    tic;

    n = size(A, 1);

    % Initialisation du vecteur
    V = ones(n, 1);
    V = V / norm(V);

    lambda = 0;
    convergence = false;

    historique = zeros(max_iterations, 3);

    echelle = norm(A, "fro");

    % Boucle iterative
    for iterations = 1:max_iterations

        % Multiplication matricielle
        W = A * V;

        norme_W = norm(W);

        % Gestion du vecteur nul
        if norme_W == 0
            lambda = 0;
            erreur = norm(A * V);

            convergence = (echelle == 0);

            historique(iterations, :) = ...
                [iterations, lambda, erreur];

            break;
        end

        % Normalisation
        V = W / norme_W;

        % Quotient de Rayleigh
        lambda = (V' * A * V) / (V' * V);

        % Calcul du residu
        erreur = norm(A * V - lambda * V);

        % Enregistrement des resultats
        historique(iterations, :) = ...
            [iterations, lambda, erreur];

        % Condition d'arret
        if erreur <= tolerance * echelle

            convergence = true;
            break;

        end

    end

    historique = historique(1:iterations, :);

    temps = toc;

end