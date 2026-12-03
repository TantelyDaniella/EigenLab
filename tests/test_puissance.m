clc;
clear;

addpath("methodes");

disp("========================================");
disp(" METHODE DE LA PUISSANCE");
disp("========================================");

% Matrice de test
A = [4, 2; 1, 3];

% Parametres
tolerance = 1e-10;
max_iterations = 1000;

% Execution de la methode
[lambda, V, iterations, erreur, temps, convergence, historique] = ...
    methode_puissance(A, tolerance, max_iterations);

disp("Matrice initiale :");
disp(A);

disp("Valeur propre dominante :");
disp(lambda);

disp("Vecteur propre associe :");
disp(V);

fprintf("Nombre d'iterations : %d\n", iterations);

fprintf("Erreur numerique : %.10e\n", erreur);

fprintf("Temps de calcul : %.10f secondes\n", temps);

if convergence

    disp("Convergence : OUI");

else

    disp("Convergence : NON");

end

disp("Verification A*V - lambda*V :");
disp(A*V - lambda*V);

disp("========================================");