# Schéma de l'architecture MVC

Ce schéma illustre les échanges entre le Modèle (Model), la Vue (View) et le Contrôleur (Controller) dans l'application d'émissions de streaming.

```mermaid
flowchart TD
    A[Utilisateur] -->|Consulte ou sélectionne une émission| B[Vue - HomePage]
    B -->|Demande les émissions| C[Contrôleur - EmissionController]
    C -->|Charge les données| D[Modèle - Emission]
    C -->|Récupère les diffusions| E[Modèle - Diffusion]
    D -->|Retourne les données| C
    E -->|Retourne les diffusions| C
    C -->|Transmet les données| B
    B -->|Affiche la liste| F[Vue - GrilleEmissions]
    F --> G[Vue - CarteEmission]
    G -->|Clic sur une émission| B
    B -->|Demande la sélection| C
    C -->|Retourne l'émission sélectionnée| B
    B -->|Ouvre la page de détails| H[Vue - DetailPage]
    H -->|Affiche les informations et diffusions| A
```

## Explication des échanges

1. **Utilisateur :** consulte la liste des émissions et sélectionne une émission.
2. **Vue :** affiche les écrans et transmet les actions de l'utilisateur.
3. **Contrôleur :** récupère les données, sélectionne une émission et prépare les informations nécessaires.
4. **Modèle :** contient les données des émissions et des diffusions.
5. **Vue de détails :** affiche l'émission sélectionnée et ses cinq diffusions.

## Conclusion

L'architecture MVC permet de séparer les données, la logique de gestion et l'affichage de l'application.