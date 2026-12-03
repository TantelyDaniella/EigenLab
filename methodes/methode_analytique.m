function [lambda, vecteurs, p, erreur, temps] = methode_analytique(A)

    tic;

    n = size(A, 1);
    I = eye(n);

    % Calcul du polynome caracteristique
    p = poly(A);

    % Calcul des valeurs propres
    lambda = roots(p);

    % Initialisation des resultats
    vecteurs = cell(n, 1);
    erreur = zeros(n, 1);

    % Calcul des vecteurs propres
    for i = 1:n

        B = A - lambda(i)*I;

        tolerance = 1e-8 * max(1, norm(A));

        V = null(B, tolerance);

        vecteurs{i} = V;

        % Verification des resultats
        if ~isempty(V)
            erreur(i) = norm(A*V - lambda(i)*V);
        else
            erreur(i) = NaN;
        end

    end

    temps = toc;

end