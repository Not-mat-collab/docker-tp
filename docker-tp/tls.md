# Configuration TLS avec Traefik

## Génération du certificat auto-signé

Le certificat TLS a été généré avec OpenSSL pour le domaine `app.localhost` :

```bash
openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
  -keyout app.localhost.key \
  -out app.localhost.crt \
  -subj "/CN=app.localhost"