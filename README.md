# SIRA - Application Force de Vente

Application mobile Flutter pour la gestion de force de vente terrain. SIRA permet aux commerciaux de gérer leurs clients, tournées, visites, commandes et alertes avec un mode hors-ligne complet.

## 📱 Fonctionnalités

### 1. Gestion des Clients/Boutiques
- ✅ Création et modification de fiches clients
- ✅ Capture GPS automatique de la localisation
- ✅ Ajout de photos (façade, intérieur) avec timestamp et GPS
- ✅ Upload de documents légaux
- ✅ Catégorisation clients (A/B/C) selon le potentiel
- ✅ Fréquence de visite configurable
- ✅ Recherche et filtres avancés

### 2. Tournées Commerciales
- ✅ Visualisation de la tournée quotidienne
- ✅ Liste optimisée des visites à effectuer
- ✅ Carte interactive avec itinéraire
- ✅ Statuts : À faire / En cours / Terminé
- ✅ Suivi de progression en temps réel
- ⚠️ Modification de tournée (protégée par mot de passe admin)

### 3. Rapports de Visite (Obligatoires)
- ✅ Capture de photos obligatoires (façade, rayons, produits)
- ✅ GPS automatique à la validation
- ✅ Horodatage début/fin de visite
- ✅ Indicateur présence responsable
- ✅ Signalement ruptures de stock
- ✅ Activité concurrentielle
- ✅ Commentaires et notes
- ✅ Liaison automatique aux commandes

### 4. Système d'Alertes
- ✅ Création d'alertes pendant les visites
- ✅ Types : Rupture grave, Litige, Concurrent, Paiement, Qualité
- ✅ Niveaux de priorité (Basse, Moyenne, Haute, Urgente)
- ✅ Photos jointes avec GPS
- ✅ Synchronisation temps réel avec dashboard admin

### 5. Module Commandes
- ✅ Catalogue produits avec packaging et prix
- ✅ Segmentation prix (Économique, Standard, Premium)
- ✅ Calcul automatique des totaux
- ✅ Liaison client + visite
- ✅ Génération numéro de commande
- ✅ Envoi à la base commerciale

### 6. Mode Hors-Ligne
- ✅ Base de données locale Drift (SQLite)
- ✅ Synchronisation automatique toutes les 15 minutes
- ✅ Tous les formulaires fonctionnent offline
- ✅ Photos stockées localement jusqu'à sync
- ✅ Indicateurs de statut de synchronisation
- ✅ Gestion intelligente des conflits

### 7. Rôles Utilisateurs
- ✅ Commercial terrain (mobile app)
- ✅ Responsable base commerciale
- ✅ Direction commerciale
- ✅ Direction financière

## 🏗️ Architecture

```
lib/
├── core/
│   ├── config/           # Configuration app
│   ├── constants/        # Constantes et enums
│   ├── theme/           # Thème Material 3
│   ├── utils/           # Utilitaires
│   └── routes/          # Navigation (GoRouter)
│
├── data/
│   ├── models/          # Modèles de données
│   ├── database/        # Base Drift (SQLite)
│   └── repositories/    # Couche d'accès données
│
├── domain/
│   ├── entities/        # Entités métier
│   └── services/        # Services métier
│       ├── auth_service.dart
│       ├── location_service.dart
│       ├── sync_service.dart
│       └── mock_data_service.dart
│
└── presentation/
    ├── providers/       # State management (Provider)
    ├── screens/         # Écrans de l'application
    │   ├── auth/       # Login
    │   ├── home/       # Dashboard
    │   ├── clients/    # Gestion clients
    │   ├── routing/    # Tournées
    │   ├── visits/     # Rapports de visite
    │   ├── alerts/     # Alertes
    │   ├── orders/     # Commandes
    │   └── profile/    # Profil utilisateur
    └── widgets/        # Widgets réutilisables
```

## 🛠️ Stack Technique

### Framework & Langage
- **Flutter** 3.8.1+
- **Dart** 3.8.1+
- **Material Design 3**

### State Management
- **Provider** 6.1.1

### Navigation
- **go_router** 14.0.2

### Base de Données Offline
- **drift** 2.16.0 (SQLite ORM)
- **sqlite3_flutter_libs** 0.5.0
- **path_provider** 2.1.2

### Localisation & Cartes
- **geolocator** 11.0.0
- **geocoding** 3.0.0
- **flutter_map** 6.1.0
- **latlong2** 0.9.0

### Images & Fichiers
- **image_picker** 1.0.7
- **file_picker** 6.1.1
- **cached_network_image** 3.3.1

### Utilitaires
- **intl** 0.19.0 (i18n, dates)
- **uuid** 4.3.3
- **shared_preferences** 2.2.2
- **connectivity_plus** 5.0.2
- **permission_handler** 11.3.0
- **url_launcher** 6.2.5

### Dev Dependencies
- **flutter_lints** 5.0.0
- **drift_dev** 2.16.0
- **build_runner** 2.4.8

## 🚀 Installation

### Prérequis
- Flutter SDK ≥ 3.8.1
- Dart SDK ≥ 3.8.1
- Android Studio / VS Code
- Un appareil ou émulateur Android/iOS

### Étapes

1. **Cloner le projet**
```bash
git clone <repository-url>
cd sira
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Générer les fichiers Drift**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Lancer l'application**
```bash
# Mode debug
flutter run

# Mode release
flutter run --release
```

## 📱 Utilisation

### Comptes de Test

L'application inclut des comptes de test pour faciliter le développement :

| Email | Mot de passe | Rôle |
|-------|--------------|------|
| commercial@sira.ma | 1234 | Commercial Terrain |
| responsable@sira.ma | 1234 | Responsable Base |
| direction.commercial@sira.ma | 1234 | Direction Commerciale |
| direction.finance@sira.ma | 1234 | Direction Financière |

### Workflow Commercial

1. **Connexion** avec identifiants
2. **Dashboard** : Vue d'ensemble (tournée, stats, alertes)
3. **Tournée du jour** : Liste des clients à visiter
4. **Démarrer visite** :
   - GPS automatique
   - Photos obligatoires
   - Saisie rapport
   - Créer commande (optionnel)
   - Créer alerte (si besoin)
5. **Terminer visite** : Validation + GPS
6. **Synchronisation** : Auto toutes les 15 min

## 🗄️ Base de Données

### Tables Principales

- **users** : Utilisateurs
- **clients** : Clients/Boutiques
- **client_photos** : Photos clients
- **client_documents** : Documents clients
- **routes** : Tournées
- **route_items** : Étapes de tournée
- **visits** : Rapports de visite
- **visit_photos** : Photos de visite
- **alerts** : Alertes
- **alert_photos** : Photos d'alertes
- **products** : Catalogue produits
- **orders** : Commandes
- **order_items** : Lignes de commande
- **sync_logs** : Logs de synchronisation

## 🎨 Design System

### Couleurs
- **Primary** : Blue (#1976D2)
- **Success** : Green (#4CAF50)
- **Warning** : Amber (#FFC107)
- **Error** : Red (#F44336)
- **Info** : Blue (#2196F3)

### Statuts
- **À faire** : Grey
- **En cours** : Blue
- **Terminé** : Green
- **Annulé** : Red

### Priorités Alertes
- **Basse** : Grey
- **Moyenne** : Amber
- **Haute** : Orange
- **Urgente** : Red

## 📊 Données de Test

L'application inclut des données mockées pour le développement :
- 6 clients pré-configurés (différentes catégories)
- 8 produits avec packaging et prix
- 1 tournée quotidienne avec 4 étapes
- 3 alertes en cours

## 🔐 Permissions Requises

### Android
- `INTERNET` : Synchronisation
- `ACCESS_FINE_LOCATION` : GPS
- `ACCESS_COARSE_LOCATION` : GPS
- `CAMERA` : Photos
- `READ_EXTERNAL_STORAGE` : Import fichiers
- `WRITE_EXTERNAL_STORAGE` : Sauvegarde photos

### iOS
- Location When In Use
- Camera
- Photo Library

## 🚧 Prochaines Étapes

- [ ] Implémenter l'API backend réelle
- [ ] Ajouter authentification JWT
- [ ] Géolocalisation background pour traçabilité
- [ ] Notifications push pour alertes urgentes
- [ ] Export PDF des rapports
- [ ] Dashboard analytics web
- [ ] Tests unitaires et d'intégration
- [ ] CI/CD pipeline
- [ ] App Store / Play Store deployment

## 📝 Notes Techniques

### Mode Offline-First
Toutes les opérations sont d'abord enregistrées localement dans Drift (SQLite), puis synchronisées avec le serveur dès que la connexion est disponible. La synchronisation est :
- **Automatique** : toutes les 15 minutes
- **Manuelle** : pull-to-refresh sur les écrans
- **Intelligente** : détection des conflits

### Capture GPS
- Précision minimale : 50 mètres
- Timeout : 30 secondes
- Automatique à la création client et validation visite

### Photos
- Compression automatique (qualité 85%)
- Taille max : 5 MB par photo
- Métadonnées GPS et timestamp

## 🤝 Contribution

Ce projet est un mock/POC. Pour contribuer :
1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 License

Ce projet est sous licence MIT.

## 📧 Contact

Pour toute question technique, contacter l'équipe de développement.
