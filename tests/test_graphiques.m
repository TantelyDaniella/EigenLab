clc;
clear;
close all;

addpath("methodes");
addpath("graphiques");

% Matrice de test
A = [4, 2; 1, 3];

% Parametres
tolerance = 1e-10;
max_iterations = 1000;

% Methode de la puissance
[lambda, V, iterations, erreur, temps, convergence, historique] = ...
    methode_puissance(A, tolerance, max_iterations);

% Affichage des vecteurs propres
afficher_vecteurs(A);

% Affichage de la convergence
afficher_convergence(historique);

disp("Les graphiques ont ete generes.");

% Maintenir les fenetres ouvertes
input("Appuyez sur Entree pour terminer...", "s");