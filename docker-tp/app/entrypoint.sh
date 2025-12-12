#!/bin/sh

# Bloque l'ICMP sortant (le conteneur ne répond plus aux ping)
iptables -A OUTPUT -p icmp -j DROP

# Lancer l'application
exec "$@"