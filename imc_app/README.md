## Structure du projet

```
imc_app/
├── pubspec.yaml
├── lib/
│   └── main.dart
└── assets/
    └── images/        
```

## Comment l'exécuter

1. Assurez-vous d'avoir Flutter installé (`flutter --version`).
2. Placez tout le dossier `imc_app` sur votre machine.
3. Ouvrez un terminal dans ce dossier et lancez :
   ```
   flutter pub get
   flutter run
   ```
   (choisissez un émulateur/appareil connecté, ou `flutter run -d chrome`
   pour le lancer dans le navigateur).

## Ajouter les images des catégories (optionnel)

Le code affiche une image différente selon la catégorie d'IMC
(`img1.png` = Maigreur, `img2.png` = Normal, `img3.png` = Surpoids,
`img4.png` = Obésité modérée, `img5.png` = Obésité sévère).

Pour les activer :
1. Ajoutez vos fichiers `img1.png`, `img2.png`, `img3.png`, `img4.png`,
   `img5.png` dans `assets/images/`.
2. Dans `pubspec.yaml`, décommentez :
   ```yaml
   flutter:
     uses-material-design: true
     assets:
       - assets/images/
   ```
3. Relancez `flutter pub get` puis `flutter run`.

Si vous n'ajoutez pas d'images, l'application fonctionne quand même :
un simple texte (img1, img2, etc.) s'affichera à la place de l'image.

## Corrections apportées par rapport au fichier original

- `Colors.black80` (qui n'existe pas dans Flutter) remplacé par
  `Colors.black87`.
- Ajout de `dispose()` pour libérer les `TextEditingController`.
- Clavier numérique adapté aux décimales (`numberWithOptions(decimal: true)`).
- Ajout d'un `errorBuilder` sur `Image.asset` pour éviter un crash si les
  images ne sont pas encore ajoutées au projet.
