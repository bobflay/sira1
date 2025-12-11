# SIRA - Guide de Démarrage Rapide

## 🚀 Lancer l'application

### 1. Installation des dépendances
```bash
flutter pub get
```

### 2. Générer le code Drift (base de données)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Lancer l'application
```bash
# Sur émulateur/appareil par défaut
flutter run

# Choisir un appareil spécifique
flutter devices
flutter run -d <device-id>
```

## 🔐 Se connecter

Utilisez un de ces comptes de test :

**Commercial** (accès complet mobile)
- Email: `commercial@sira.ma`
- Mot de passe: `1234`

**Responsable**
- Email: `responsable@sira.ma`
- Mot de passe: `1234`

## 📱 Fonctionnalités Principales

### Dashboard (Écran d'accueil)
- Vue de la tournée du jour avec progression
- Stats rapides (alertes, clients)
- Accès rapide à toutes les fonctions

### Clients
1. **Liste** : Recherche et filtres par catégorie
2. **Détail** : Infos complètes + actions rapides
3. **Créer** : Formulaire avec GPS auto

### Tournée
1. **Ma Tournée** : Liste séquentielle des visites
2. **Carte** : Vue cartographique avec marqueurs
3. **Statuts** : À faire → En cours → Terminé

### Visites
1. Démarrer depuis la tournée
2. Photos OBLIGATOIRES (min 1)
3. Remplir le rapport
4. Valider → GPS capturé automatiquement

### Alertes
1. Créer pendant ou hors visite
2. Choisir type + priorité
3. Ajouter photos (optionnel)
4. Soumission → visible dashboard admin

### Commandes
1. Sélectionner client
2. Ajouter produits (quantités)
3. Total calculé automatiquement
4. Enregistrer

## 🗂️ Structure du Code

```
lib/
├── core/              # Configuration, constantes, thème, routing
├── data/              # Modèles, database Drift
├── domain/            # Services (auth, GPS, sync, mock data)
├── presentation/
│   ├── providers/    # State management
│   └── screens/      # UI de l'app
└── main.dart
```

## 🔧 Commandes Utiles

```bash
# Vérifier les erreurs
flutter analyze

# Formater le code
flutter format lib/

# Tests
flutter test

# Build APK
flutter build apk

# Build iOS
flutter build ios
```

## 📊 Données de Test

### Clients
- 6 clients mockés (Casablanca)
- Catégories A, B, C
- Coordonnées GPS réelles

### Produits
- 8 produits boissons
- Prix de 5 DH à 18 DH
- Packaging varié

### Tournée
- 4 étapes pré-configurées
- 1 terminée, 1 en cours, 2 à faire

### Alertes
- 3 alertes actives
- Types variés (rupture, litige, concurrent)
- Priorités différentes

## 🐛 Dépannage

### Problème : Erreur Drift
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Problème : GPS ne marche pas
- Vérifier permissions dans AndroidManifest.xml / Info.plist
- Utiliser un vrai appareil (émulateur = GPS simulé)

### Problème : Photos ne marchent pas
- Permissions caméra requises
- Tester sur appareil réel

## 📝 Notes Importantes

1. **Mode Offline** : Tout fonctionne sans connexion
2. **Sync Auto** : Toutes les 15 min quand online
3. **Photos** : Stockées localement jusqu'à sync
4. **GPS** : Capturé à chaque création client/visite

## 🎯 Workflow Typique

```
Connexion
  ↓
Dashboard → voir tournée
  ↓
Cliquer "Ma Tournée"
  ↓
Cliquer ▶️ sur premier client
  ↓
Prendre photos (min 1)
  ↓
Remplir rapport
  ↓
(Optionnel) Créer commande
  ↓
(Optionnel) Créer alerte
  ↓
Valider visite
  ↓
Retour tournée → client suivant
```

## 📚 Ressources

- [Flutter Docs](https://docs.flutter.dev/)
- [Drift Docs](https://drift.simonbinder.eu/)
- [Material Design 3](https://m3.material.io/)
- [GoRouter](https://pub.dev/packages/go_router)

---

**Version** : 1.0.0
**Date** : 2024
