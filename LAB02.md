
# LAB 2 – Déploiement d'une application Web avec Terraform et Docker

À l'aide de Terraform et du provider Docker, vous devez déployer une application Web composée de deux services : un serveur Web Nginx et un Backend Python.

Les deux conteneurs doivent communiquer à travers un réseau Docker dédié.

Consultez la [documentation officielle du provider Docker](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs) pour identifier les ressources nécessaires.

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

## Travail demandé

1. **Configuration du provider :** déclarer et configurer le provider Docker.
2. **Gestion des images :** télécharger les images Docker nécessaires.
3. **Réseau Docker :** créer un réseau personnalisé pour permettre la communication entre les conteneurs.
4. **Déploiement des conteneurs :** créer les conteneurs Nginx et Backend Python et exposer le port 8080 du serveur Web.
5. **Variables et persistance :** configurer les variables d'environnement du Backend et créer un volume Docker pour assurer la persistance des données.
6. **Gestion de l'infrastructure :** définir les outputs, modifier le port externe de Nginx, observer les changements avec `terraform plan`, appliquer les modifications et détruire l'infrastructure avec `terraform destroy`.
