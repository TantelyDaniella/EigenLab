clc;
clear;
close all;

% Importation des modules
racine = fileparts(mfilename("fullpath"));

addpath(fullfile(racine, "methodes"));
addpath(fullfile(racine, "utils"));
addpath(fullfile(racine, "graphiques"));

% Matrice par defaut
A = [4, 2; 1, 3];

% Parametres de la methode de la puissance
tolerance = 1e-10;
max_iterations = 1000;

% Boucle principale
while true

    clc;

    disp("==================================================");
    disp("     CALCUL DES VALEURS ET VECTEURS PROPRES");
    disp("                  GNU OCTAVE");
    disp("==================================================");

    disp("Matrice actuelle :");
    disp(A);

    disp("1. Saisir une nouvelle matrice");
    disp("2. Informations de la matrice");
    disp("3. Methode eig()");
    disp("4. Methode du polynome caracteristique");
    disp("5. Methode de la puissance");
    disp("6. Comparer les trois methodes");
    disp("7. Representer les vecteurs propres");
    disp("8. Graphiques de convergence");
    disp("0. Quitter");

    choix = input("Votre choix : ", "s");

    switch choix

        case "1"

            while true

                try
                    B = input("Saisissez une matrice carree : ");

                    if valider_matrice(B)
                        A = double(B);
                        disp("Matrice enregistree.");
                        break;
                    end

                catch
                    disp("Saisie incorrecte.");
                end

            end

        case "2"

            disp("Dimensions :");
            disp(size(A));

            disp("Determinant :");
            disp(det(A));

            disp("Trace :");
            disp(trace(A));

            disp("Rang :");
            disp(rank(A));

            disp("Polynome caracteristique :");
            disp(poly(A));

        case "3"

            [V, D, erreur, temps] = methode_eig(A);

            disp("Valeurs propres :");
            disp(diag(D));

            disp("Vecteurs propres :");
            disp(V);

            fprintf("Residu : %.10e\n", erreur);
            fprintf("Temps : %.10f s\n", temps);

        case "4"

            [lambda, vecteurs, p, erreur, temps] = ...
                methode_analytique(A);

            disp("Polynome caracteristique :");
            disp(p);

            for i = 1:length(lambda)

                fprintf("\nValeur propre %d :\n", i);
                disp(lambda(i));

                disp("Vecteurs propres associes :");
                disp(vecteurs{i});

                fprintf("Residu : %.10e\n", erreur(i));

            end

            fprintf("Temps : %.10f s\n", temps);

        case "5"

            [lambda, V, iterations, erreur, temps, ...
                convergence, historique] = ...
                methode_puissance(A, tolerance, max_iterations);

            disp("Valeur propre estimee :");
            disp(lambda);

            disp("Vecteur propre associe :");
            disp(V);

            fprintf("Iterations : %d\n", iterations);
            fprintf("Residu : %.10e\n", erreur);
            fprintf("Temps : %.10f s\n", temps);

            if convergence
                disp("Convergence : OUI");
            else
                disp("Convergence : NON");
            end

        case "6"

            [V1, D1, e1, t1] = methode_eig(A);

            [l2, V2, p, e2, t2] = methode_analytique(A);

            [l3, V3, it, e3, t3, conv, hist] = ...
                methode_puissance(A, tolerance, max_iterations);

            fprintf("\n%-25s %15s %15s\n", ...
                "Methode", "Temps (s)", "Residu");

            fprintf("%-25s %15.8f %15.5e\n", ...
                "eig()", t1, e1);

            if any(isnan(e2))
                residu2 = NaN;
            else
                residu2 = max(e2);
            end

            fprintf("%-25s %15.8f %15.5e\n", ...
                "Polynome", t2, residu2);

            fprintf("%-25s %15.8f %15.5e\n", ...
                "Puissance", t3, e3);

            fprintf("\nIterations de la puissance : %d\n", it);

            if ~conv
                disp("Attention : la puissance n'a pas converge.");
            end

            disp("Les methodes ne calculent pas toutes le meme nombre de valeurs propres.");

        case "7"

            afficher_vecteurs(A);

        case "8"

            [lambda, V, iterations, erreur, temps, ...
                convergence, historique] = ...
                methode_puissance(A, tolerance, max_iterations);

            afficher_convergence(historique);

            if ~convergence
                disp("Attention : convergence non atteinte.");
            end

        case "0"

            disp("Merci d'avoir utilise notre programme.");
            close all;
            break;

        otherwise

            disp("Choix invalide.");

    end

    input("\nAppuyez sur Entree pour continuer...", "s");

end