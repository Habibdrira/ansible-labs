#!/bin/bash

# Script de test final pour vérifier le déploiement Apache
# Vérifie le statut du service et la connectivité HTTP

echo "=========================================="
echo "  VÉRIFICATION FINALE DU DÉPLOIEMENT"
echo "=========================================="
echo ""

echo "1. Statut Apache :"
ansible workers -m shell -a "systemctl is-active apache2" -i inventory

echo ""
echo "2. Port d'écoute :"
ansible workers -m shell -a "ss -tlnp | grep :8080" -i inventory

echo ""
echo "3. Test HTTP :"
for worker in worker1 worker2; do
    HTTP_CODE=$(ansible $worker -m shell -a "curl -s -o /dev/null -w '%{http_code}' http://localhost:8080" -i inventory 2>/dev/null | grep -oP '\d{3}' | tail -1)
    if [ "$HTTP_CODE" = "200" ]; then
        echo "   ✓ $worker : HTTP $HTTP_CODE OK"
    else
        echo "   ✗ $worker : HTTP $HTTP_CODE ERREUR"
    fi
done

echo ""
echo "4. Contenu de la page (titre) :"
ansible workers -m shell -a "curl -s http://localhost:8080 | grep -oP '<title>.*?</title>'" -i inventory

echo ""
echo "5. Contenu de la page (h1) :"
ansible workers -m shell -a "curl -s http://localhost:8080 | grep -oP '<h1>.*?</h1>'" -i inventory

echo ""
echo "=========================================="
echo "  ACCÈS AUX SERVEURS"
echo "=========================================="
echo ""
echo "  Worker1 : http://192.168.1.20:8080"
echo "  Worker2 : http://192.168.1.30:8080"
echo ""
echo "=========================================="
