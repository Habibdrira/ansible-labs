#!/bin/bash

# Couleurs pour le terminal
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

echo -e "${MAGENTA}================================================================${NC}"
echo -e "${MAGENTA}🚀 TEST COMPLET DU LAB 3 ANSIBLE${NC}"
echo -e "${MAGENTA}   Automatisation de la gestion des configurations${NC}"
echo -e "${MAGENTA}   Atelier 3 : Utilisation des variables avec Ansible${NC}"
echo -e "${MAGENTA}================================================================${NC}"
echo ""

echo -e "${CYAN}Ce test va exécuter :${NC}"
echo -e "  1️⃣  Partie 1 : Questions 1 à 7 (Variables et Facts)"
echo -e "  2️⃣  Partie 2 : Hiérarchie des variables"
echo ""

read -p "Voulez-vous continuer ? (O/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Oo]$ ]] && [[ ! -z $REPLY ]]; then
    echo -e "${YELLOW}Test annulé.${NC}"
    exit 0
fi
echo ""

# Exécuter Partie 1
echo -e "${BLUE}▶️  Lancement de la Partie 1...${NC}"
./test_partie1.sh
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Erreur dans la Partie 1${NC}"
    exit 1
fi
echo ""

# Pause entre les parties
echo -e "${CYAN}Partie 1 terminée !${NC}"
read -p "Appuyez sur ENTRÉE pour passer à la Partie 2..."
echo ""

# Exécuter Partie 2
echo -e "${BLUE}▶️  Lancement de la Partie 2...${NC}"
./test_partie2.sh
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Erreur dans la Partie 2${NC}"
    exit 1
fi
echo ""

# RÉSUMÉ FINAL GLOBAL
echo -e "${MAGENTA}================================================================${NC}"
echo -e "${GREEN}🎉🎉🎉 LAB 3 COMPLET TERMINÉ AVEC SUCCÈS ! 🎉🎉🎉${NC}"
echo -e "${MAGENTA}================================================================${NC}"
echo ""
echo -e "${CYAN}📋 RÉCAPITULATIF GLOBAL :${NC}"
echo ""
echo -e "${YELLOW}✅ PARTIE 1 - Exploration des variables :${NC}"
echo "  • Question 1 : Variables et module debug"
echo "  • Question 2 : Informations réseau"
echo "  • Question 3 : Ansible Facts complets"
echo "  • Question 4 : OS et répertoires"
echo "  • Question 5 : Conditions (when) + redémarrage"
echo "  • Question 6 : Conditions (when) + services"
echo "  • Question 7 : Utilisation des registres"
echo ""
echo -e "${YELLOW}✅ PARTIE 2 - Hiérarchie des variables :${NC}"
echo "  1. group_vars/all        → 'groupvar'"
echo "  2. hosts.yml             → 'hostsvar'"
echo "  3. host_vars/hostname    → 'hostvar'"
echo "  4. playbook.yml vars     → 'playbookvar'"
echo "  5. -e (ligne commande)   → 'cmd' ⭐ (PRIORITÉ MAX)"
echo ""
echo -e "${MAGENTA}🎓 COMPÉTENCES ACQUISES :${NC}"
echo "  ✓ Manipulation des variables Ansible"
echo "  ✓ Utilisation des Ansible Facts"
echo "  ✓ Conditions avec when"
echo "  ✓ Registres pour capturer des sorties"
echo "  ✓ Compréhension de la hiérarchie des variables"
echo "  ✓ Modules : debug, command, gather_facts"
echo ""
echo -e "${CYAN}📁 Fichiers du lab :${NC}"
ls -1 *.yml
echo ""
echo -e "${GREEN}Félicitations ! 🎊${NC}"
echo ""
