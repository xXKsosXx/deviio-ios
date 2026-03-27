# Deviio iOS

Application iOS de gestion de devis et factures pour freelances.

## Setup

### Avec Xcode (recommande)

1. Ouvrir Xcode > File > New > Project > App
   - Product Name: `Deviio`
   - Organization Identifier: `fr.lumileo`
   - Interface: SwiftUI
   - Language: Swift
   - Minimum Deployment: iOS 16

2. Supprimer les fichiers generes par defaut (ContentView.swift, etc.)

3. Glisser le dossier `Deviio/` dans le projet Xcode

4. Ajouter le Swift Package:
   - File > Add Package Dependencies
   - URL: `https://github.com/supabase/supabase-swift`
   - Version: 2.x

5. Build & Run sur simulateur iPhone

### Structure

```
Deviio/
├── App/DeviioApp.swift          # Point d'entree
├── Core/
│   ├── Supabase/                # Client Supabase
│   └── Models/                  # Modeles de donnees
├── Features/
│   ├── Auth/                    # Connexion / Inscription
│   ├── Home/                    # Dashboard + TabView
│   ├── Documents/               # Gestion documents
│   ├── Clients/                 # Gestion clients
│   └── Settings/                # Reglages
├── Design/Theme.swift           # Design system
└── Resources/Assets.xcassets    # Assets
```

## Tech Stack

- Swift / SwiftUI
- Supabase Swift SDK 2.x
- iOS 16+
