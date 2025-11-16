#!/bin/bash

# Couleurs pour le terminal
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

echo -e "${BLUE}================================================================${NC}"
echo -e "${BLUE}🧪 TEST PARTIE 2 : HIÉRARCHIE DES VARIABLES${NC}"
echo -e "${BLUE}   III. Comprendre la priorité des variables${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""

# Vérifier la structure
echo -e "${CYAN}📁 Vérification de la structure des fichiers...${NC}"
if [ -d "group_vars" ] && [ -d "host_vars" ]; then
    echo -e "${GREEN}✅ Répertoires group_vars et host_vars présents${NC}"
else
    echo -e "${RED}❌ Répertoires manquants${NC}"
    exit 1
fi
echo ""

# Afficher la configuration
echo -e "${CYAN}📄 Configuration actuelle :${NC}"
echo ""
echo -e "${YELLOW}1️⃣  group_vars/all :${NC}"
cat group_vars/all
echo ""
echo -e "${YELLOW}2️⃣  hosts.yml (extrait) :${NC}"
grep -A 2 "var:" hosts.yml | head -5
echo ""
echo -e "${YELLOW}3️⃣  host_vars/worker1 :${NC}"
cat host_vars/worker1 2>/dev/null || echo -e "${MAGENTA}(fichier peut ne pas exister)${NC}"
echo ""
echo -e "${YELLOW}4️⃣  playbook.yml (section vars) :${NC}"
grep -A 2 "vars:" playbook.yml
echo ""

read -p "Appuyez sur ENTRÉE pour commencer les tests..."
echo ""

# TEST 1
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}🧪 TEST 1 : Priorité sans host_vars${NC}"
echo -e "${CYAN}   Variables actives :${NC}"
echo -e "   • group_vars/all = 'groupvar'"
echo -e "   • hosts.yml = 'hostsvar'"
echo -e "   • playbook.yml vars = 'playbookvar'"
echo -e "${MAGENTA}   Résultat attendu : ${NC}${GREEN}playbookvar${NC} ${CYAN}(vars dans playbook)${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml playbook.yml
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# TEST 2
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}🧪 TEST 2 : Variable en ligne de commande${NC}"
echo -e "${CYAN}   Variables actives :${NC}"
echo -e "   • group_vars/all = 'groupvar'"
echo -e "   • hosts.yml = 'hostsvar'"
echo -e "   • host_vars/worker1 = 'hostvar'"
echo -e "   • playbook.yml vars = 'playbookvar'"
echo -e "   • ${GREEN}Ligne de commande -e var=cmd${NC}"
echo -e "${MAGENTA}   Résultat attendu : ${NC}${GREEN}cmd${NC} ${CYAN}(ligne de commande = priorité MAX)${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml playbook.yml -e var=cmd
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# TEST 3 - Vérification avec worker2
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}🧪 TEST 3 : Vérification worker2 (sans host_vars)${NC}"
echo -e "${CYAN}   Worker2 n'a pas de fichier dans host_vars/${NC}"
echo -e "${MAGENTA}   Résultat attendu pour worker2 : ${NC}${GREEN}playbookvar${NC}"
echo -e "${MAGENTA}   Résultat attendu pour worker1 : ${NC}${GREEN}hostvar${NC} ${CYAN}(si host_vars existe)${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml playbook.yml
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# TEST 4 - Test avec variable différente
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}🧪 TEST 4 : Test avec valeur personnalisée${NC}"
echo -e "${CYAN}   Commande : ansible-playbook -i hosts.yml playbook.yml -e var='test_custom'${NC}"
echo -e "${MAGENTA}   Résultat attendu : ${NC}${GREEN}test_custom${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml playbook.yml -e var='test_custom'
echo ""

# TABLEAU RÉCAPITULATIF
echo -e "${BLUE}================================================================${NC}"
echo -e "${GREEN}🎉 PARTIE 2 TERMINÉE !${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""
echo -e "${CYAN}📊 HIÉRARCHIE DES VARIABLES (du moins au plus prioritaire) :${NC}"
echo ""
echo -e "  ${YELLOW}Priorité 1${NC} (la plus basse)"
echo -e "  ⬇️  ${CYAN}group_vars/all${NC}"
echo -e "       └─ var = 'groupvar'"
echo ""
echo -e "  ${YELLOW}Priorité 2${NC}"
echo -e "  ⬇️  ${CYAN}hosts.yml (inventory)${NC}"
echo -e "       └─ var = 'hostsvar'"
echo ""
echo -e "  ${YELLOW}Priorité 3${NC}"
echo -e "  ⬇️  ${CYAN}host_vars/hostname${NC}"
echo -e "       └─ var = 'hostvar'"
echo ""
echo -e "  ${YELLOW}Priorité 4${NC}"
echo -e "  ⬇️  ${CYAN}playbook.yml (vars:)${NC}"
echo -e "       └─ var = 'playbookvar'"
echo ""
echo -e "  ${YELLOW}Priorité 5${NC} ${GREEN}(la plus haute)${NC} ⭐"
echo -e "  ⬆️  ${GREEN}Ligne de commande (-e)${NC}"
echo -e "       └─ var = 'cmd' ou toute autre valeur"
echo ""
echo -e "${BLUE}================================================================${NC}"
echo -e "${MAGENTA}💡 Règle à retenir :${NC}"
echo -e "   ${CYAN}Plus la variable est définie 'tard' dans le processus,"
echo -e "   plus elle a de priorité et écrase les valeurs précédentes.${NC}"
echo ""
echo -e "${YELLOW}📚 Documentation Ansible :${NC}"
echo -e "   https://docs.ansible.com/ansible/latest/user_guide/playbooks_variables.html#variable-precedence-where-should-i-put-a-variable"
echo ""
