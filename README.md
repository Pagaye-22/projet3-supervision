# Projet 3 : Supervision des serveurs (Prometheus, Alertmanager, Grafana)

## Architecture
- **mon01** (192.168.56.10) : Prometheus, Alertmanager, Grafana, Blackbox Exporter, systemd-journal-remote
- **srv01** (192.168.56.11) : Serveur applicatif & RAID 5 (
ode_exporter TLS + Basic Auth, systemd-journal-upload)
- **bkp01** (192.168.56.12) : Serveur de sauvegarde (
ode_exporter TLS + Basic Auth, systemd-journal-upload)

## Structure du dépôt
- configs/ : Configurations Prometheus, Alertmanager, Node Exporter, Blackbox, Journald et pare-feu 
ftables
- scripts-and-timers/ : Scripts des indicateurs métier et unités systemd associées
- grafana/ : Exports JSON des tableaux de bord
- docs/ : Fiches d'alerte, comptes rendus d'incident et note de prévision
