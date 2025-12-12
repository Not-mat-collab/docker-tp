Ce projet a pour objectif de mettre en place une application conteneurisée sécurisée avec Docker dans un environnement local.

Une application Flask est déployée derrière un reverse proxy Traefik. L’accès à l’application se fait uniquement en HTTPS à l’aide d’un certificat auto-signé. Lors de la première connexion, le navigateur affiche un avertissement de sécurité, ce qui est normal dans un environnement local cf : IMG1. Après validation de cet avertissement, l’application est accessible et fonctionnelle cf : IMG2.

Traefik est utilisé pour gérer le routage HTTPS vers l’application ainsi que vers les outils de supervision. Aucun service applicatif n’est exposé directement sur l’hôte. Les accès se font uniquement via les domaines app.localhost et monitoring.localhost.

Une solution de monitoring a été mise en place avec cAdvisor, Prometheus et Grafana. cAdvisor collecte les métriques des conteneurs. Prometheus récupère ces métriques sans être exposé sur l’hôte. Grafana est accessible uniquement via Traefik en HTTPS sur le domaine monitoring.localhost cf : IMG3.

Un dashboard Grafana a été créé afin de visualiser l’état des conteneurs. Il affiche l’utilisation du CPU, la consommation mémoire, les entrées et sorties disque ainsi que l’uptime des conteneurs cf : IMG4/5.

Une registry Docker privée locale a été déployée afin de mettre en place un pipeline CI/CD simple. L’image de l’application est construite localement, puis taggée et poussée dans la registry privée. Le déploiement de l’application se fait uniquement à partir de cette registry via docker-compose.

La registry est exposée sur le port 5001 au lieu du port 5000 afin d’éviter un conflit local. Elle fonctionne en HTTP et est déclarée comme insecure registry dans Docker Desktop, ce qui est adapté à un environnement de test local. Sur Docker Desktop macOS, l’utilisation explicite de l’IPv4 a été nécessaire afin d’éviter des problèmes de résolution liés à IPv6.

L’architecture réseau est segmentée en plusieurs réseaux Docker. Le réseau secure_front est utilisé pour l’exposition via Traefik. Le réseau secure_back est utilisé pour les services applicatifs internes. Le réseau monitoring_net est réservé aux services de supervision. Cette segmentation permet de limiter les communications entre les services et de renforcer la sécurité.

Les services sensibles comme Prometheus et cAdvisor ne sont pas accessibles directement depuis l’hôte. Leur accès est limité au réseau interne de monitoring. L’application ne peut pas communiquer directement avec les services de monitoring, ce qui a été vérifié par des tests depuis le conteneur applicatif.

Les fichiers importants du projet sont les suivants.

Le fichier docker-compose.yml permet de définir l’ensemble des services, des réseaux Docker et des règles de routage Traefik. Il centralise la configuration de l’infrastructure.

Le dossier app contient l’application Flask ainsi que son Dockerfile. Ce Dockerfile permet de construire l’image Docker de l’application.

Le dossier monitoring contient la configuration de Prometheus ainsi que les fichiers nécessaires à la supervision.

Le dossier docs contient la documentation du projet, notamment les fichiers décrivant la partie TLS, le pipeline CI/CD et la sécurité.

Ce projet met en œuvre les notions de conteneurisation, reverse proxy, HTTPS, supervision, registry privée, CI/CD et isolation réseau. Il constitue une architecture fonctionnelle et sécurisée adaptée à un environnement de test local.
