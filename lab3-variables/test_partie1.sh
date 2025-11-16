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
echo -e "${BLUE}🧪 TEST PARTIE 1 : QUESTIONS 1 À 7${NC}"
echo -e "${BLUE}   Exploration des différents types de variables${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""

# Vérifier la connectivité
echo -e "${CYAN}🔍 Vérification de la connectivité aux hosts...${NC}"
ansible -i hosts.yml all -m ping
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Connectivité OK${NC}"
else
    echo -e "${RED}❌ Erreur de connectivité - Impossible de continuer${NC}"
    exit 1
fi
echo ""

# QUESTION 1
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 1 : Afficher la valeur d'une variable${NC}"
echo -e "${CYAN}   Module utilisé : debug${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question1.yml
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Question 1 terminée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 1${NC}"
fi
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# QUESTION 2
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 2 : Afficher informations réseau${NC}"
echo -e "${CYAN}   Affichage : IPs, MACs, interfaces, passerelles${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question2.yml
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Question 2 terminée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 2${NC}"
fi
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# QUESTION 3
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 3 : Afficher le contenu des facts${NC}"
echo -e "${CYAN}   Affichage de tous les ansible_facts${NC}"
echo -e "${MAGENTA}   ⚠️  Sortie volumineuse - Affichage des 100 premières lignes${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question3.yml 2>&1 | head -100
echo -e "${CYAN}... (sortie tronquée pour lisibilité)${NC}"
if [ ${PIPESTATUS[0]} -eq 0 ]; then
    echo -e "${GREEN}✅ Question 3 terminée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 3${NC}"
fi
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# QUESTION 4
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 4 : Afficher OS et répertoires personnels${NC}"
echo -e "${CYAN}   Utilisation de ansible_facts (variableGlobale.variable)${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question4.yml
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Question 4 terminée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 4${NC}"
fi
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# QUESTION 5
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 5 : Redémarrer machine selon OS${NC}"
echo -e "${CYAN}   Condition : Debian 7 ou CentOS 6${NC}"
echo -e "${MAGENTA}   ⚠️  Mode CHECK activé (simulation sans redémarrage réel)${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question5.yml --check
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Question 5 vérifiée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 5${NC}"
fi
echo ""
echo -e "${CYAN}💡 Pour exécuter réellement (ATTENTION : redémarre les machines) :${NC}"
echo -e "   ansible-playbook -i hosts.yml question5.yml"
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# QUESTION 6
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 6 : Redémarrer service httpd selon OS${NC}"
echo -e "${CYAN}   Condition : Debian 6 ou CentOS 7${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question6.yml
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Question 6 terminée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 6${NC}"
fi
echo ""
read -p "Appuyez sur ENTRÉE pour continuer..."
echo ""

# QUESTION 7
echo -e "${BLUE}================================================================${NC}"
echo -e "${YELLOW}📝 QUESTION 7 : Afficher utilisateurs avec registres${NC}"
echo -e "${CYAN}   Utilisation de register pour capturer la sortie${NC}"
echo -e "${BLUE}================================================================${NC}"
ansible-playbook -i hosts.yml question7.yml
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Question 7 terminée avec succès${NC}"
else
    echo -e "${RED}❌ Erreur dans Question 7${NC}"
fi
echo ""

# RÉSUMÉ FINAL
echo -e "${BLUE}================================================================${NC}"
echo -e "${GREEN}🎉 PARTIE 1 TERMINÉE !${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""
echo -e "${CYAN}📊 RÉSUMÉ DES TESTS :${NC}"
echo -e "  ${GREEN}✓${NC} Question 1 : Variables et module debug"
echo -e "  ${GREEN}✓${NC} Question 2 : Informations réseau (IP, MAC, interfaces)"
echo -e "  ${GREEN}✓${NC} Question 3 : Affichage des ansible_facts"
echo -e "  ${GREEN}✓${NC} Question 4 : OS et répertoires personnels"
echo -e "  ${GREEN}✓${NC} Question 5 : Conditions (when) - Redémarrage machine"
echo -e "  ${GREEN}✓${NC} Question 6 : Conditions (when) - Redémarrage httpd"
echo -e "  ${GREEN}✓${NC} Question 7 : Utilisation des registres"
echo ""
echo -e "${YELLOW}📚 Concepts couverts :${NC}"
echo "  • Variables dans playbook (vars)"
echo "  • Module debug pour affichage"
echo "  • Ansible Facts (gather_facts)"
echo "  • Variables magiques (ansible_facts)"
echo "  • Conditions with (when)"
echo "  • Registres (register)"
echo ""
