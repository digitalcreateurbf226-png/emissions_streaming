                          APPLICATION D'ÉMISSION DE STREAMING

Présentation du projet

Cette application mobile a été développée avec Flutter, elle permet d afficher une liste d'émissions de streaming et de consulter le détail de chaque émission.
Le projet utilise l'architecture MVC (Modèle, View, Contrôleur) afin de separer les  responsabilités et de faciliter l'organisation du code.

Architecture MVC
Le projet est organiser en trois couches principales a savoir : 

Le Model ; le dossier lib/model contient les classes de données et la logique du métier.
L’émission.dart : represente une émission avec son identifiant, son nom, sa chaîne radio et son image.
diffusion.dart : représente une diffusion avec son nom, sa date et sa durée.
Le modèle ne dépend pas des widgets.

Le view : le dossier lib/views contient les interfaces graphiques de l applicatio.
Hom-page.dart : affiche la page principale et la barre de navigation.
Le grille-émission. dart : affiche les émissions dans la grille réactive.
La carte-émission .dart : affiche l'image, le nom et les chaînes radio d'une émission.
Le detail-page.dart : affiche les informations d'une emission et ses cinq diffusions.
Les Views reçoivent les données et les affichent aux utilisateurs.

Contrôleur : le dossier lib/controller contient :
L'émission-contrôleur.dart : il gère le changement des émissions, leur récupération, la sélection d'une émission et la génération des diffusions aléatoires.
Le contrôleur assure la coordination entre les données et les vues.

Fonctionnalites realisees

Affichage des émissions dans une grille réactive.
Affichage de l'image, du nom et de la chaîne radio.
Navigation vers la page de détails
Animation Heroentre la grille et la page de détails.
Affichage de cinq diffusions aléatoires
Affichage des dates, des durées et des icônes de volume.
Présence de la barre de navigation inférieure : Accueil, Recherche, Profil.

Technologies utilisées

Flutter
Dart
Package : responsive-grid

Organisation du projet

Lib / model : emission.dart - diffusion.dart
Views / home-page.dart / grille-emission.dart / cart-emission.dart / detail-page.dart
Controller : emission-controller.dart
main.dart
assets : images
README.md

Installation et exécution 

Pour l'installer, les dependances, et l executer : 

Flutter pub get

Pour lancer l’application : 

Flutter run

Pour verifier le code : 

flutter analyse

Tests

L’application a été exécutée sur un téléphone Android.
Les fonctionnalités suivantes ont été vérifiées : 

Affichage des émissions.
Navigation vers les détails.
Affichage de l'image et des informations de l'émission
Affichage des cinq diffusions avec leurs dates, leurs durées et leurs icones de volume.

Conclusion

Cette activité a permis de réaliser une application Flutter de streaming en appliquant l'architecture MVC. La séparation entre les modèles, les vues et le contrôleur facilite la compréhension, la maintenance et l'évolution du projet.

