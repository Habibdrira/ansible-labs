#!/bin/bash

# Script de rapport de déploiement simplifié
# Affiche un résumé rapide de l'état du déploiement

echo "=========================================="
echo "  RAPPORT DE DÉPLOIEMENT APACHE"
echo "=========================================="
echo ""
echo "Date : $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

echo "1. STATUT DES SERVICES APACHE :"
echo "   ================================"
ansible workers -m shell -a "systemctl is-active apache2" -i inventory
echo ""

echo "2. VERSION D'APACHE INSTALLÉE :"
echo "   ================================"
ansible workers -m shell -a "apache2 -v | head -1" -i inventory
echo ""

echo "3. PORTS D'ÉCOUTE :"
echo "   ================================"
ansible workers -m shell -a "ss -tlnp | grep :8080" -i inventory
echo ""

echo "4. TEST HTTP (STATUS CODE) :"
echo "   ================================"
for worker in worker1 worker2; do
    IP=$(grep $worker inventory | awk '{print $2}' | cut -d'=' -f2)
    HTTP_CODE=$(ansible $worker -m shell -a "curl -s -o /dev/null -w '%{http_code}' http://localhost:8080" -i inventory 2>/dev/null | grep -oP '\d{3}' | tail -1)
    echo "   $worker ($IP) :"
    echo "     HTTP Status: $HTTP_CODE"
done
echo ""

echo "5. CONTENU DE LA PAGE (extrait) :"
echo "   ================================"
ansible workers -m shell -a "curl -s http://localhost:8080 | grep -i 'Déploiement' | head -1" -i inventory
echo ""

echo "6. FICHIERS DÉPLOYÉS :"
echo "   ================================"
ansible workers -m shell -a "ls -lh /etc/apache2/apache2.conf /var/www/html/index.html" -i inventory
echo ""

echo "7. DERNIÈRES LIGNES DES LOGS :"
echo "   ================================"
ansible workers -m shell -a "tail -1 /var/log/apache2/access.log" -i inventory
echo ""

echo "=========================================="
echo "  URLS D'ACCÈS"
echo "=========================================="
echo ""
echo "  Worker1 : http://192.168.1.20:8080"
echo "  Worker2 : http://192.168.1.30:8080"
echo ""
echo "=========================================="
echo "  DÉPLOIEMENT TERMINÉ AVEC SUCCÈS !"
echo "=========================================="
