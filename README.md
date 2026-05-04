```text

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


# civic_voice

##  Description

CivicVoice2026 est une plateforme de **consultation citoyenne numérique sécurisée**, conçue pour permettre aux citoyens maliens de s’exprimer entre les élections.

Elle permet aux autorités locales de publier des consultations, aux citoyens de voter de manière sécurisée, et de suivre publiquement les engagements pris par les élus.

##  Problème

Au Mali :

- 79 % des citoyens ne se sentent pas représentés entre deux élections  
- Il n’existe aucun mécanisme officiel de participation citoyenne continue  
- Les engagements des élus ne sont pas suivis publiquement  

Résultat : perte de confiance, frustration sociale, décisions déconnectées.

##  Solution

CivicVoice propose :

-  **Vote citoyen sécurisé** (1 personne = 1 vote)
-  **Transparence via blockchain** (résultats immuables)
-  **Résultats en temps réel**
-  **Suivi des engagements des élus**
-  **Accessibilité mobile**

##  Fonctionnalités principales

###  Côté citoyen
- Inscription / connexion (OTP simulé)
- Consultation des votes actifs
- Vote unique sécurisé
- Visualisation des résultats
- Suivi des engagements


###  Côté autorités
- Création de consultations
- Suivi des votes en temps réel
- Ajout d’engagements publics

##  Fonctionnalités Secondaire
- Gestion du thème sombre et claire
- Partagerl'application
- Contacter le support



## Architecture du projet

```text
Frontend (Mobile)
        ↓
Backend API (Express.js + Prisma)
        ↓
Base de données (PostgreSQL)
        ↓
Blockchain (hash des votes consultation et engagements)



## Installation et Utilisation

### Prérequis
*   [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.19.0 ou supérieure)
*   [Dart SDK](https://dart.dev/get-started/sdk) (v3.3.0 ou supérieure)
*   Un émulateur Android/iOS ou un appareil physique

### Installation
1.  **Cloner le dépôt :**
    ```bash
    git clone https://github.com/votre-utilisateur/civic_voice.git
    cd civic_voice
    ```
2.  **Installer les dépendances :**
    ```bash
    flutter pub get
    ```
3.  **Lancer l'application :**
    ```bash
    flutter run
    ```

### Utilisation
1.  **Navigation :** Utilisez le menu latéral (Drawer) pour accéder à votre profil, aux paramètres ou au support.
2.  **Recherche :** Utilisez l'icône loupe dans la barre supérieure pour filtrer les consultations par titre.
3.  **Vote :** Cliquez sur le bouton "Voter" d'une carte pour voir les détails, consulter les statistiques actuelles (graphique) et soumettre votre choix.
4.  **Thème :** Changez l'apparence de l'application dans l'onglet "Paramètres".

---

## Structure des dossiers (Architecture)
L'application suit une architecture basée sur les principes de **Clean Code** et **GetX Pattern** :
  lib/
├── core/                  # Code partagé et immuable
│   ├── theme/             # Couleurs et styles (Charte graphique CivicVoice)
│   ├── values/            # Constantes (URLs API NestJS, clés)
│   └── utils/             # Fonctions utilitaires
├── data/                  # Couche de données (Backend & Blockchain)
│   ├── models/            # Modèles (Consultation, Vote, Engagement)
│   ├── providers/         # Requêtes HTTP vers NestJS
│   └── repositories/      # Logique de transformation des données
├── modules/               # Fonctionnalités de l'application (Modules GetX)
│   ├── home/              # Tableau de bord des statistiques 
│   │   ├── bindings/      # Injection du HomeController
│   │   ├── controller/    # Logique métier du module
│   │   └── view/          # Interface utilisateur
│   ├── vote/              # Système de consultation et vote sécurisé 
│   ├── engagements/       # Registre des engagements des élus 
│   └── auth/              # Authentification (Citoyen/Autorité) 
├── routes/                # Gestion de la navigation
│   ├── app_pages.dart     # Liste des pages et leurs Bindings
│   └── app_routes.dart    # Noms des chemins (ex: '/vote')
└── main.dart              # Initialisation avec GetMaterialApp
