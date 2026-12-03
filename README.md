# EigenLab

![GNU Octave](https://img.shields.io/badge/GNU%20Octave-Scientific%20Computing-0790C0)
![Language](https://img.shields.io/badge/Language-Octave-orange)
![Status](https://img.shields.io/badge/Status-Functional-brightgreen)

## Présentation

EigenLab est une application scientifique développée avec GNU Octave dans le cadre d'un projet académique de calcul numérique. Elle permet de calculer et de visualiser les valeurs propres et les vecteurs propres d'une matrice carrée à travers une interface graphique interactive.

## Objectifs

- Comprendre les valeurs propres et les vecteurs propres.
- Implémenter différentes méthodes de résolution.
- Étudier la précision numérique et la convergence des méthodes.
- Visualiser les vecteurs propres en deux et trois dimensions.

## Fonctionnalités

- Saisie et validation de matrices carrées.
- Calcul des valeurs propres et des vecteurs propres.
- Calcul du déterminant, de la trace et du rang.
- Mesure du temps de calcul et du résidu numérique.
- Configuration de la tolérance et du nombre maximal d'itérations pour la méthode de la puissance.
- Représentation graphique 2D et 3D des vecteurs propres réels.
- Rotation interactive du graphique 3D.
- Courbes de convergence disponibles dans les scripts graphiques séparés.
- Réinitialisation de l'interface.

## Fondement mathématique

Un scalaire λ est une valeur propre d'une matrice carrée A s'il existe un vecteur non nul v tel que :

$$Av = \lambda v$$

Le vecteur v est appelé vecteur propre associé à λ. Les valeurs propres sont les racines du polynôme caractéristique :

$$\det(\lambda I-A)=0$$

La qualité d'une approximation peut être évaluée par le résidu :

$$r=\|Av-\lambda v\|_2$$

## Méthodes de calcul

| Méthode | Principe | Résultats |
|---|---|---|
| Fonction `eig()` | Algorithmes numériques intégrés à Octave | Ensemble des valeurs propres et vecteurs associés |
| Polynôme caractéristique | Calcul des racines et recherche des espaces propres | Valeurs propres et bases des espaces propres, sous réserve de la précision numérique |
| Méthode de la puissance | Multiplications matricielles et normalisations successives | Approximation de la valeur propre dominante et de son vecteur associé, sous conditions de convergence |

## Technologies utilisées

- GNU Octave : calcul numérique et programmation.
- Qt : interface graphique native d'Octave.
- Visual Studio Code : environnement de développement.
- Git et GitHub : gestion de versions et publication du code.

## Architecture du projet

```text
EigenLab/
├── main.m
├── lancer_interface.m
├── interface/
│   └── interface_principale.m
├── methodes/
│   ├── methode_eig.m
│   ├── methode_analytique.m
│   └── methode_puissance.m
├── graphiques/
├── utils/
│   ├── valider_matrice.m
│   └── verifier_resultats.m
├── tests/
├── resultats/
└── README.md
```

## Installation et exécution

### Prérequis

GNU Octave avec prise en charge de l'interface graphique Qt et Git.

Sous Ubuntu ou Debian :

```bash
sudo apt update
sudo apt install octave git
```

### Récupération du projet

Cloner le dépôt depuis son URL GitHub (remplacer `VOTRE_IDENTIFIANT` par le nom du propriétaire du dépôt) :

```bash
git clone https://github.com/VOTRE_IDENTIFIANT/EigenLab.git
cd EigenLab
```

### Lancement

```bash
octave lancer_interface.m
```

Saisir une matrice carrée, sélectionner une méthode puis cliquer sur **Calculer**.

## Exemple d'utilisation

Pour la matrice suivante :

```text
4 2
1 3
```

Les valeurs propres sont 5 et 2. Des vecteurs propres normalisés associés sont :

| Valeur propre | Vecteur propre approximatif |
|---|---|
| 5 | (0.894427, 0.447214) |
| 2 | (-0.707107, 0.707107) |

Le signe des vecteurs propres peut varier sans modifier leur validité.

La méthode de la puissance retourne uniquement une approximation de la valeur propre dominante, ici 5.

## Tests

Depuis la racine du projet :

```bash
octave tests/test_methodes.m
octave tests/test_puissance.m
```

Les tests permettent de vérifier les résultats numériques et la convergence sur des matrices de référence.

## Limites

- La méthode de la puissance classique ne calcule pas toutes les valeurs propres et ne converge pas nécessairement pour toute matrice.
- Le calcul par polynôme caractéristique peut être sensible aux erreurs d'arrondi, notamment pour les grandes matrices.
- La représentation géométrique directe est limitée aux vecteurs propres réels de dimension 2 ou 3.
- Les temps de calcul dépendent de la machine et des matrices utilisées.

## Documentation

- [Documentation officielle de GNU Octave](https://docs.octave.org/)

## Contexte académique

Projet de calcul numérique consacré au calcul des valeurs propres et des vecteurs propres d'une matrice avec GNU Octave.