# 🧾 Avito Exemplaire - Annonces en Ligne avec Notifications

Bienvenue dans **Avito Exemplaire**, un site web de petites annonces développé avec **Ruby on Rails**, avec un système de **notifications en temps réel** via **ActionCable** et **Sidekiq**.

---

## 🔧 Fonctionnalités

- 🔍 Recherche d’annonces par mots-clés ou catégories
- 🗂 Publication et gestion d’annonces
- 👤 Authentification personnalisée (sans Devise)
- 💬 Système de commentaires
- 🔔 **Notifications en temps réel** lors de nouveaux commentaires
- 📬 Affichage dynamique via **Bootstrap** + **WebSocket**
- 🎯 Backend asynchrone avec **Sidekiq**

---

## 🚀 Technologies utilisées

- **Ruby on Rails 7**
- **ActionCable** pour les WebSockets
- **Sidekiq** pour les jobs en arrière-plan
- **Redis** pour Sidekiq
- **Bootstrap 5** pour le design
- **Importmap Rails** (pas de Webpack)

---

## ⚙️ Installation

### Prérequis

- Ruby >= 3.1.6
- Redis
- PostgreSQL ou SQLite (selon config)
- Node (si tu veux utiliser esbuild/stimulus)

### Étapes

```bash
# Cloner le repo
git clone https://github.com/votre-compte/avito-exemplaire.git
cd avito-exemplaire

# Installer les gems
bundle install

# Installer les dépendances JS via importmap
bin/rails importmap:install

# Créer la base de données
bin/rails db:setup

# Lancer Sidekiq (dans un terminal séparé)
bundle exec sidekiq

# Lancer le serveur
bin/rails server
#Arborescence principale
.
├── app/
│   ├── controllers/
│   ├── models/
│   ├── views/
│   ├── jobs/                    # NotificationBroadcastJob
│   ├── channels/                # NotificationChannel
│   └── javascript/
│       ├── application.js
│       ├── channels/
│       │   └── notification_channel.js
│       └── controllers/
├── config/
│   └── importmap.rb
├── bin/
├── db/
├── Procfile.dev (si utilisé)
└── README.md
