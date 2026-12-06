
# LAB 1 – Déploiement d'une infrastructure AWS avec Terraform

À l'aide de Terraform et du provider AWS, vous devez déployer une infrastructure permettant d'héberger un serveur Web accessible depuis Internet.

Consultez la [documentation officielle du provider AWS](https://registry.terraform.io/providers/hashicorp/aws/latest) pour identifier les ressources et les Data Sources nécessaires.

**Attention :** Il faut distinguer deux notions dans la documentation :
- **Data Sources** : permettent de récupérer des informations sur des ressources AWS existantes.
- **Resources** : permettent de créer et de gérer des ressources AWS.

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
