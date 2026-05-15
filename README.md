# Docker Stack - PostgreSQL + pgAdmin + Portainer

Ce projet fournit un environnement Docker complet prêt à l'emploi contenant :

- **PostgreSQL** (Base de données relationnelle)
- **pgAdmin 4** (Interface web d'administration PostgreSQL)
- **Portainer CE** (Interface web pour gérer Docker)

L'objectif est de permettre à n'importe quel développeur de lancer rapidement un environnement local stable et réutilisable.

---

## 📌 Services inclus

| Service     | Description | Port |
|------------|-------------|------|
| PostgreSQL | Base de données relationnelle | 5432 |
| pgAdmin    | Interface web pour PostgreSQL | 5050 |
| Portainer  | Interface web pour gérer Docker | 9000 / 9443 |

---

## 📂 Structure du projet
docker-stack/
│── docker-compose.yml # Déclaration des services Docker
│── .env # Variables d'environnement (ports, user, mots de passe)
│── Makefile # Commandes simplifiées (make up, make down, etc.)
│── README.md # Documentation


---

## ⚙️ Prérequis

Avant d’utiliser ce projet, tu dois avoir :

- Docker Engine installé
- Docker Compose installé (ou docker compose plugin)
- Make installé
- (Optionnel) WSL2 si tu es sur Windows

---

## 🔍 Vérifier l'installation de Docker

### Vérifier Docker
Commande :

```bash
docker --version

📌 Explication :
Cette commande vérifie que Docker est bien installé et affiche sa version.

Vérifier Docker Compose

Commande :

docker compose version

📌 Explication :
Docker Compose est l’outil qui permet de lancer plusieurs conteneurs à partir d’un fichier docker-compose.yml.

Vérifier Make

Commande :

make --version

📌 Explication :
Le projet contient un Makefile qui permet de lancer des commandes plus rapidement (ex: make up au lieu de docker compose up -d).

🚀 Installation du projet
Étape 1 : Créer ou cloner le projet

Place-toi dans ton répertoire de travail et crée un dossier :

mkdir docker-stack
cd docker-stack

📌 Explication :
On crée un dossier dédié pour stocker tous les fichiers du projet.

Étape 2 : Ajouter les fichiers du projet

Tu dois avoir dans ton dossier :

.env
docker-compose.yml
Makefile
README.md

📌 Explication :
Ces fichiers définissent la stack complète Docker.

🔑 Configuration du projet (fichier .env)

Le fichier .env contient toutes les variables d'environnement nécessaires au projet.

Exemple de .env :

# ============================
# POSTGRES CONFIG
# ============================
POSTGRES_USER=admin
POSTGRES_PASSWORD=admin123
POSTGRES_DB=mydb
POSTGRES_PORT=5432

# ============================
# PGADMIN CONFIG
# ============================
PGADMIN_EMAIL=admin@admin.com
PGADMIN_PASSWORD=admin123
PGADMIN_PORT=5050

# ============================
# PORTAINER CONFIG
# ============================
PORTAINER_HTTP_PORT=9000
PORTAINER_HTTPS_PORT=9443

📌 Explication :

POSTGRES_USER : utilisateur admin PostgreSQL
POSTGRES_PASSWORD : mot de passe de la base PostgreSQL
POSTGRES_DB : nom de la base par défaut créée au démarrage
POSTGRES_PORT : port local exposé sur ta machine (5432)
PGADMIN_EMAIL : identifiant de connexion pgAdmin
PGADMIN_PASSWORD : mot de passe pgAdmin
PGADMIN_PORT : port local exposé (5050)
PORTAINER_HTTP_PORT : port Portainer en HTTP
PORTAINER_HTTPS_PORT : port Portainer en HTTPS

⚠️ Conseil :
En entreprise, il ne faut jamais mettre de mots de passe simples comme admin123.
Utilise des mots de passe sécurisés.

🐳 Docker Compose : services inclus

Le fichier docker-compose.yml définit les 3 services principaux.

Services
Service	Nom du conteneur	Port local	Description
PostgreSQL	postgres_db	5432	Base de données
pgAdmin	pgadmin	5050	Interface web PostgreSQL
Portainer	portainer	9000/9443	Interface web Docker
▶️ Démarrer l'environnement
Commande
make up

📌 Explication :
Cette commande exécute :

docker compose up -d

Elle :

télécharge les images Docker nécessaires
crée un réseau Docker privé (stack_network)
crée les volumes de persistance
démarre PostgreSQL, pgAdmin et Portainer en arrière-plan (-d)
🔍 Vérifier que tout fonctionne
Voir les conteneurs actifs

Commande :

make ps

📌 Explication :
Affiche tous les conteneurs gérés par Docker Compose ainsi que leur état.

Voir les logs des services

Commande :

make logs

📌 Explication :
Affiche les logs en temps réel de tous les services (PostgreSQL, pgAdmin, Portainer).
Très utile pour diagnostiquer un problème de démarrage.

🌍 Accès aux interfaces web
pgAdmin

URL :

👉 http://localhost:5050

Identifiants (définis dans .env) :

Email : admin@admin.com
Mot de passe : admin123

📌 Explication :
pgAdmin est une interface web qui permet :

créer des tables
exécuter des requêtes SQL
gérer les utilisateurs PostgreSQL
explorer les bases de données
Portainer

URL HTTP :

👉 http://localhost:9000

URL HTTPS :

👉 https://localhost:9443

📌 Explication :
Portainer est une interface web qui permet :

voir les conteneurs en cours
démarrer/arrêter des conteneurs
inspecter les logs
gérer les images, volumes, réseaux Docker
déployer des stacks docker-compose via interface
🐘 Connexion de pgAdmin à PostgreSQL

Une fois sur pgAdmin :

Clique sur Add New Server
Onglet General
Name : PostgresLocal
Onglet Connection
Host name/address : postgres
Port : 5432
Username : admin
Password : admin123
Coche Save Password
Clique sur Save

📌 Explication importante :
Dans Docker, les services communiquent via leur nom.
Le nom du service PostgreSQL est postgres, donc pgAdmin doit utiliser postgres comme host.

🔌 Connexion PostgreSQL depuis l'extérieur (DBeaver, DataGrip, etc.)

Tu peux aussi te connecter depuis un outil externe comme DBeaver.

Paramètres :

Host : localhost
Port : 5432
Database : mydb
Username : admin
Password : admin123

📌 Explication :
Le port 5432 du conteneur PostgreSQL est exposé vers ta machine locale.

🧠 Utilisation du Makefile

Le projet contient un Makefile pour simplifier les commandes Docker.

Démarrer l'environnement
make up

📌 Explication :
Lance tous les services en arrière-plan.

Arrêter l'environnement
make down

📌 Explication :
Stoppe tous les conteneurs sans supprimer les volumes.
Les données PostgreSQL sont conservées.

Redémarrer l'environnement
make restart

📌 Explication :
Arrête puis relance immédiatement tous les services.

Voir les conteneurs
make ps

📌 Explication :
Affiche la liste des services Docker et leur état.

Voir les logs
make logs

📌 Explication :
Affiche les logs en temps réel de tous les services.

Nettoyer complètement (⚠️ suppression des données)
make clean

📌 Explication :
Cette commande supprime :

conteneurs
réseaux
volumes

⚠️ Les volumes contenant PostgreSQL seront supprimés.
Donc toutes les données seront perdues.

🐘 Accéder au terminal PostgreSQL (psql)

Commande :

make postgres-shell

📌 Explication :
Permet d’entrer directement dans PostgreSQL via le client psql.

Exemple de commande SQL :

SELECT version();

Lister les tables :

\dt

Quitter PostgreSQL :

\q
💾 Persistance des données (Volumes Docker)

Le projet utilise des volumes Docker :

postgres_data → stocke les données PostgreSQL
pgadmin_data → stocke la configuration pgAdmin
portainer_data → stocke la configuration Portainer

📌 Explication :
Même si tu arrêtes les conteneurs, les données restent sauvegardées.

🛑 Arrêter le projet proprement

Commande :

make down

📌 Explication :
Stoppe les conteneurs sans supprimer les données.

🧹 Réinitialiser le projet à zéro

Commande :

make clean

📌 Explication :
Supprime tout l’environnement (y compris les volumes).
Après cela, tu repars de zéro.

🧾 Dépannage
Problème : Docker ne démarre pas

Erreur fréquente :

Cannot connect to the Docker daemon

Solution :

sudo systemctl start docker

📌 Explication :
Le service Docker n’est pas lancé, donc les commandes Docker échouent.

Problème : pgAdmin ne démarre pas

Commande :

docker logs -f pgadmin

📌 Explication :
Affiche les logs du conteneur pgAdmin pour voir l'erreur exacte.

Problème : PostgreSQL ne démarre pas

Commande :

docker logs -f postgres_db

📌 Explication :
Affiche les logs PostgreSQL (mot de passe incorrect, volume corrompu, etc.)

🔐 Sécurité (Recommandations)

Ce projet est destiné au développement local.

Pour un usage en production :

utiliser des mots de passe forts
ne jamais versionner .env en public
utiliser un reverse proxy (Nginx / Traefik)
activer SSL correctement
configurer des backups PostgreSQL
📌 Commandes utiles Docker (rappel)
Voir les images
docker images
Voir les volumes
docker volume ls
Voir les réseaux
docker network ls
Supprimer tous les conteneurs arrêtés
docker container prune