clc;
clear;

addpath("methodes");

A = [4, 2; 1, 3];

disp("========================================");
disp(" METHODE DU POLYNOME CARACTERISTIQUE");
disp("========================================");

[lambda, vecteurs, p, erreur, temps] = ...
    methode_analytique(A);

disp("Matrice initiale :");
disp(A);

disp("Polynome caracteristique :");
disp(p);

disp("Valeurs propres :");
disp(lambda);

for i = 1:length(lambda)

    fprintf("\nValeur propre numero %d :\n", i);
    disp(lambda(i));

    disp("Vecteurs propres associes :");
    disp(vecteurs{i});

    fprintf("Erreur numerique : %.10e\n", erreur(i));

end

fprintf("\nTemps de calcul : %.10f secondes\n", temps);