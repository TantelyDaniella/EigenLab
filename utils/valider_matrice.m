function valide = valider_matrice(A)

    valide = false;

    if ~isnumeric(A)
        disp("Erreur : la matrice doit etre numerique.");
        return;
    end

    if isempty(A)
        disp("Erreur : la matrice ne doit pas etre vide.");
        return;
    end

    if ~ismatrix(A)
        disp("Erreur : les donnees doivent former une matrice.");
        return;
    end

    [m, n] = size(A);

    if m ~= n
        disp("Erreur : la matrice doit etre carree.");
        return;
    end

    if any(~isfinite(A(:)))
        disp("Erreur : la matrice contient des valeurs invalides.");
        return;
    end

    valide = true;

end