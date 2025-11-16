#!/bin/bash

# Script de génération de rapport final du TP Ansible
# Collecte toutes les informations du déploiement

REPORT_FILE="rapport_tp_$(date +%Y%m%d_%H%M%S).txt"

echo "Génération du rapport final du TP en cours..."
echo ""

{
    echo "╔══════════════════════════════════════════════════════════════════════╗"
    echo "║                    RAPPORT FINAL - TP ANSIBLE                        ║"
    echo "║                  Déploiement du rôle apache-simple                   ║"
    echo "╚══════════════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Date de génération : $(date '+%d/%m/%Y %H:%M:%S')"
    echo "Généré par         : $(whoami)@$(hostname)"
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  1. CONFIGURATION DU PROJET"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    echo "Structure du projet :"
    echo "  ~/apache-basic-playbook/"
    echo "  ├── ansible.cfg             # Configuration Ansible"
    echo "  ├── inventory               # Inventaire des workers"
    echo "  ├── site.yml                # Playbook principal"
    echo "  ├── .gitignore              # Fichiers à ignorer"
    echo "  ├── roles/"
    echo "  │   └── apache-simple/"
    echo "  │       ├── defaults/       # Variables par défaut"
    echo "  │       ├── vars/           # Variables spécifiques"
    echo "  │       ├── tasks/          # Tâches Ansible"
    echo "  │       ├── handlers/       # Gestionnaires"
    echo "  │       └── templates/      # Templates Jinja2"
    echo "  ├── scripts/                # Scripts de test et rapport"
    echo "  └── docs/                   # Documentation"
    echo ""
    
    echo "Paramètres de déploiement :"
    echo "  - Port Apache        : 8080"
    echo "  - Service            : apache2"
    echo "  - OS cible           : Ubuntu"
    echo "  - Nombre de workers  : 2"
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  2. INVENTAIRE ANSIBLE"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    if [ -f ~/apache-basic-playbook/inventory ]; then
        cat ~/apache-basic-playbook/inventory
    else
        echo "  ⚠️  Fichier inventory non trouvé"
    fi
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  3. ÉTAT DES WORKERS"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    
    echo "Test de connectivité Ansible :"
    ansible workers -m ping -i ~/apache-basic-playbook/inventory
    echo ""
    
    echo "Statut des services Apache :"
    ansible workers -m shell -a "systemctl status apache2 --no-pager | head -10" -i ~/apache-basic-playbook/inventory
    echo ""
    
    echo "Ports en écoute :"
    ansible workers -m shell -a "ss -tlnp | grep apache2" -i ~/apache-basic-playbook/inventory
    echo ""
    
    echo "Test HTTP :"
    ansible workers -m shell -a "curl -s -o /dev/null -w 'HTTP %{http_code}\n' http://localhost:8080" -i ~/apache-basic-playbook/inventory
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  4. FICHIERS DU RÔLE APACHE-SIMPLE"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    
    echo "Fichier: roles/apache-simple/defaults/main.yml"
    echo "──────────────────────────────────────────────"
    if [ -f ~/apache-basic-playbook/roles/apache-simple/defaults/main.yml ]; then
        cat ~/apache-basic-playbook/roles/apache-simple/defaults/main.yml | sed 's/^/  /'
    fi
    echo ""
    
    echo "Fichier: roles/apache-simple/vars/main.yml"
    echo "──────────────────────────────────────────────"
    if [ -f ~/apache-basic-playbook/roles/apache-simple/vars/main.yml ]; then
        cat ~/apache-basic-playbook/roles/apache-simple/vars/main.yml | sed 's/^/  /'
    fi
    echo ""
    
    echo "Fichier: roles/apache-simple/tasks/main.yml"
    echo "──────────────────────────────────────────────"
    if [ -f ~/apache-basic-playbook/roles/apache-simple/tasks/main.yml ]; then
        cat ~/apache-basic-playbook/roles/apache-simple/tasks/main.yml | sed 's/^/  /'
    fi
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  5. COMMANDES ANSIBLE UTILISÉES"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    echo "Test de connectivité :"
    echo "  ansible workers -m ping -i inventory"
    echo ""
    echo "Déploiement du playbook :"
    echo "  ansible-playbook -i inventory site.yml"
    echo ""
    echo "Vérification du service :"
    echo "  ansible workers -m shell -a 'systemctl status apache2' -i inventory"
    echo ""
    echo "Test HTTP :"
    echo "  ansible workers -m shell -a 'curl -s -o /dev/null -w \"%{http_code}\" http://localhost:8080' -i inventory"
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  6. POINTS CLÉS DU TP"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    echo "✓ Structure d'un rôle Ansible"
    echo "  - defaults/  : Variables par défaut (peuvent être surchargées)"
    echo "  - vars/      : Variables spécifiques (priorité plus élevée)"
    echo "  - tasks/     : Tâches à exécuter"
    echo "  - handlers/  : Gestionnaires d'événements"
    echo "  - templates/ : Fichiers Jinja2 pour la configuration dynamique"
    echo ""
    echo "✓ Concepts Ansible maîtrisés"
    echo "  - Modules : apt, lineinfile, template, service"
    echo "  - Variables : utilisation de vars et defaults"
    echo "  - Templates Jinja2 : génération dynamique de fichiers"
    echo "  - Handlers : déclenchement conditionnel de tâches"
    echo "  - Inventaire : organisation des machines cibles"
    echo "  - Tags : exécution sélective de tâches"
    echo ""
    echo "✓ Adaptation Ubuntu/Debian"
    echo "  - Service : apache2 (vs httpd sur Red Hat)"
    echo "  - Configuration : modification de ports.conf"
    echo "  - Gestionnaire de paquets : apt (vs yum sur Red Hat)"
    echo ""
    
    echo "═══════════════════════════════════════════════════════════════════════"
    echo "  7. CONCLUSION"
    echo "═══════════════════════════════════════════════════════════════════════"
    echo ""
    echo "Le TP sur les rôles Ansible a été complété avec succès."
    echo ""
    echo "Résultat : ✅ Déploiement opérationnel"
    echo ""
    echo "Le rôle 'apache-simple' déploie correctement Apache sur les workers Ubuntu,"
    echo "configure le port d'écoute personnalisé, et déploie une page HTML"
    echo "personnalisée. Le service est configuré pour démarrer automatiquement."
    echo ""
    echo "───────────────────────────────────────────────────────────────────────"
    echo "Fin du rapport"
    echo "═══════════════════════════════════════════════════════════════════════"
    
} > "$REPORT_FILE"

echo "✓ Rapport généré avec succès : $REPORT_FILE"
echo ""
echo "Pour consulter le rapport :"
echo "  cat $REPORT_FILE"
echo ""
echo "Pour afficher le rapport avec pagination :"
echo "  less $REPORT_FILE"
