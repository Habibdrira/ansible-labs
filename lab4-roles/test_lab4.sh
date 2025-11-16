#!/bin/bash

# Couleurs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

echo -e "${BLUE}================================================================${NC}"
echo -e "${BLUE}🧪 TEST COMPLET DU LAB 4 : RÔLES ANSIBLE${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""

# 1. Vérification de la structure
echo -e "${CYAN}📁 1. Vérification de la structure du rôle...${NC}"
REQUIRED_FILES=(
    "site.yml"
    "inventory"
    "roles/apache-simple/tasks/main.yml"
    "roles/apache-simple/handlers/main.yml"
    "roles/apache-simple/defaults/main.yml"
    "roles/apache-simple/vars/main.yml"
    "roles/apache-simple/templates/index.html.j2"
    "roles/apache-simple/templates/httpd.conf.j2"
)

ALL_PRESENT=true
for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "  ${GREEN}✓${NC} $file"
    else
        echo -e "  ${RED}✗${NC} $file ${RED}(MANQUANT)${NC}"
        ALL_PRESENT=false
    fi
done
echo ""

if [ "$ALL_PRESENT" = false ]; then
    echo -e "${RED}❌ Certains fichiers sont manquants. Vérifiez la structure.${NC}"
    exit 1
fi

# 2. Vérification de la syntaxe
echo -e "${CYAN}📝 2. Vérification de la syntaxe YAML...${NC}"
if ansible-playbook site.yml --syntax-check > /dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} Syntaxe YAML correcte"
else
    echo -e "  ${RED}✗${NC} Erreur de syntaxe YAML"
    ansible-playbook site.yml --syntax-check
    exit 1
fi
echo ""

# 3. Vérification de l'inventaire
echo -e "${CYAN}📋 3. Vérification de l'inventaire...${NC}"
if ansible-inventory -i inventory --list > /dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} Inventaire valide"
    echo -e "\n${YELLOW}Hosts configurés :${NC}"
    ansible-inventory -i inventory --list -y | grep -A 5 "workers"
else
    echo -e "  ${RED}✗${NC} Erreur dans l'inventaire"
    exit 1
fi
echo ""

# 4. Test de connectivité
echo -e "${CYAN}🔌 4. Test de connectivité aux hosts...${NC}"
if ansible -i inventory workers -m ping > /dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} Tous les hosts sont accessibles"
    ansible -i inventory workers -m ping
else
    echo -e "  ${RED}✗${NC} Problème de connectivité avec certains hosts"
    echo -e "${YELLOW}Détails :${NC}"
    ansible -i inventory workers -m ping
fi
echo ""

# 5. Dry-run
echo -e "${CYAN}🧪 5. Simulation du déploiement (mode check)...${NC}"
read -p "Lancer la simulation ? (O/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]] || [[ -z $REPLY ]]; then
    ansible-playbook -i inventory site.yml --check
    echo ""
fi

# 6. Exécution réelle
echo -e "${CYAN}🚀 6. Exécution réelle du playbook...${NC}"
echo -e "${YELLOW}⚠️  Cette étape va modifier la configuration des serveurs${NC}"
read -p "Voulez-vous exécuter le playbook ? (o/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    ansible-playbook -i inventory site.yml
    
    # Vérification post-déploiement
    echo ""
    echo -e "${CYAN}7. Vérification du déploiement...${NC}"
    
    echo -e "${YELLOW}Vérification du service Apache :${NC}"
    ansible -i inventory workers -m shell -a "systemctl status apache2 | head -5"
    
    echo ""
    echo -e "${YELLOW}Vérification du port d'écoute :${NC}"
    ansible -i inventory workers -m shell -a "ss -tlnp | grep apache"
    
    echo ""
    echo -e "${GREEN}✅ Déploiement terminé !${NC}"
    echo ""
    echo -e "${CYAN}💡 Testez l'accès web :${NC}"
    echo "  • http://worker1:8080"
    echo "  • http://worker2:8080"
else
    echo -e "${YELLOW}Exécution annulée${NC}"
fi

echo ""
echo -e "${BLUE}================================================================${NC}"
echo -e "${GREEN}✅ TESTS TERMINÉS${NC}"
echo -e "${BLUE}================================================================${NC}"
