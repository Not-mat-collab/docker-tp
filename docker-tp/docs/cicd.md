# CI/CD Docker avec Registry Privée

## Registry locale
Une registry Docker locale est déployée avec l'image `registry:2`.
Elle permet de stocker et distribuer les images Docker en local (sans Docker Hub).

## Port utilisé
La registry est exposée sur le port 5001 (hôte) -> 5000 (conteneur), afin d'éviter un conflit local sur 5000.

## Commandes utilisées (pipeline manuel)

### 1) Build de l'image applicative
```bash
docker build -t app:latest ./app

tag pour le repository : docker tag app:latest host.docker.internal:5001/app:latest

push dans le repo docker push host.docker.internal:5001/app:latest