
# LAB 1 – Déploiement d'une infrastructure AWS avec Terraform

Consultez la [documentation officielle du provider AWS](https://registry.terraform.io/providers/hashicorp/aws/latest) pour identifier les ressources et les Data Sources nécessaires.

## Partie 1 – Création de l'infrastructure avec Terraform

**Objectif :** utiliser Terraform et le provider AWS pour déployer une infrastructure réseau et une instance EC2 Ubuntu accessible depuis Internet.

## Architecture cible

```mermaid
flowchart TB
    Internet(("Internet"))

    G1["G1 — VPC<br/>10.0.0.0/16"]

    subgraph AWS["AWS — Infrastructure"]
        G2["G2 — Public Subnet<br/>10.0.1.0/24"]
        G3["G3 — Internet Gateway"]
        G4["G4 — Route Table<br/>0.0.0.0/0 → IGW"]
        G5["G5 — Security Group<br/>HTTP : 80<br/>SSH : 22"]
        G6["G6 — EC2 Ubuntu<br/>t3.micro"]

        G2 --> G6
        G5 --> G6
        G4 --> G2
        G3 --> G4
    end

    G1 --> G2
    G1 --> G3
    G1 --> G4
    G1 --> G5

    Internet <--> G3
```
À l'aide des ressources Terraform et des Data Sources :

1. Configurer le provider AWS.
2. Créer un VPC avec le CIDR `10.0.0.0/16`.
3. Créer un sous-réseau public avec le CIDR `10.0.1.0/24`.
4. Créer une Internet Gateway et l'associer au VPC.
5. Créer une table de routage permettant l'accès à Internet et l'associer au sous-réseau public.
6. Créer un Security Group autorisant les connexions HTTP (port 80) et SSH (port 22).
7. Déployer une instance EC2 Ubuntu de type `t3.micro`. Utiliser une Data Source pour récupérer dynamiquement l'AMI Ubuntu.

## Partie 2 – Modularisation de l'infrastructure avec Terraform

**Objectif :** transformer l'infrastructure réalisée dans la première partie en une architecture basée sur les modules Terraform, sans modifier le résultat final.

### Travail demandé

1. Reprendre la solution développée dans la partie 1.
2. Créer un module `networking` regroupant les ressources liées à l'infrastructure réseau (VPC, Subnet, Internet Gateway, Route Table et Security Group).
3. Créer un module `computing` regroupant les éléments nécessaires au déploiement de l'instance EC2.
4. Définir les variables nécessaires dans chaque module.
5. Définir les outputs permettant de transmettre les informations nécessaires entre les modules.
6. Modifier le fichier principal `main.tf` pour appeler les deux modules.
7. Déployer l'infrastructure et vérifier que le résultat est identique à celui obtenu dans la première partie.

### Structure du projet attendue

```text
LAB1/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
│
└── modules/
    ├── networking/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── computing/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```
