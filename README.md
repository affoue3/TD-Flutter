# TD FLUTTER

**Nom et prénom :** N'DRI Affoue Rolly

**Groupe :** 3 - L3 MIAGE

## Projet : Boutique

Application Flutter qui affiche la liste des produits de l'API [Fake Store API](https://fakestoreapi.com/products).

### Organisation du code

```
lib/
├── main.dart              Point d'entrée de l'application
├── controllers/           Contrôleurs (panier, favoris, produits)
├── models/                Modèles de données (Product, LignePanier)
├── screens/               Écrans (liste des produits, détail, panier)
├── services/              Appels à l'API (ProductApi)
└── widgets/               Composants réutilisables (CarteProduit, EcranErreur)
```

### Lancer le projet

```bash
flutter pub get
flutter run
```
