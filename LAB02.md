
# LAB 2 – Déploiement d'une application Web avec Terraform et Docker

À l'aide de Terraform et du provider Docker, vous devez déployer une application Web composée de deux services : un serveur Web Nginx et un Backend Python.
Consultez la [documentation officielle du provider Docker](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs) pour identifier les ressources nécessaires.

## Partie 1 – Déploiement avec les ressources Terraform

Les deux conteneurs doivent communiquer à travers un réseau Docker dédié.

**Objectif :** utiliser Terraform pour automatiser le déploiement d'un serveur Web Nginx sur Docker.

## Architecture cible

```mermaid
flowchart TB
    User(("Utilisateur"))
    subgraph Docker["Environnement Docker"]
        Network["Réseau Docker dédié"]
        Nginx["Conteneur Nginx<br/>Port 8080"]
        Backend["Conteneur Backend Python"]
        Volume["Volume Docker<br/>Persistance des données"]

        Nginx <--> Network
        Backend <--> Network
        Backend --- Volume
    end
    User --> Nginx
```


### Travail demandé

1. Configurer le provider Docker.
2. Télécharger l'image officielle Nginx depuis Docker Hub.
3. Créer un conteneur Docker nommé `terraform-web` à partir de cette image.
4. Exposer le port 80 du conteneur sur le port 8080 de la machine hôte.
5. Définir des variables pour configurer le nom du conteneur et le port externe.
6. Définir des outputs pour afficher le nom et l'identifiant du conteneur.
7. Modifier le port externe de 8080 à 9090, puis observer les changements avec `terraform plan`.
8. Appliquer les modifications et vérifier l'accès au serveur Web.
9. Détruire les ressources créées avec `terraform destroy`.

## Partie 2 – Modularisation avec Terraform

**Objectif :** réorganiser la solution développée dans la première partie en utilisant les modules Terraform, tout en conservant le même résultat final.

### Travail demandé

1. Reprendre la solution de la première partie.
2. Créer un module `web_server` regroupant les ressources nécessaires au téléchargement de l'image Nginx et à la création du conteneur.
3. Définir les variables nécessaires dans le module.
4. Définir les outputs permettant de récupérer les informations du conteneur.
5. Modifier le fichier principal `main.tf` pour appeler le module `web_server`.
6. Déployer l'infrastructure et vérifier son fonctionnement.
7. Modifier le port externe depuis le module racine et vérifier les changements avec `terraform plan`.
8. Détruire l'infrastructure avec `terraform destroy`.

### Structure du projet attendue

```text
LAB2/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
│
└── modules/
    └── web_server/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```
