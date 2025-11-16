#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${BLUE}================================================================${NC}"
echo -e "${BLUE}🧪 TEST COMPLET DU LAB 5 : RÔLES AVANCÉS${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""

# Vérification des fichiers
echo -e "${CYAN}📁 1. Vérification des fichiers requis${NC}"
FILES=("ansible.cfg" "requirements.yml" "sync_time.yml" "create_issue.yml" "inventory")
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo -e "  ${GREEN}✓${NC} $file"
    else
        echo -e "  ${RED}✗${NC} $file ${RED}(MANQUANT)${NC}"
    fi
done
echo ""

# Vérification du rôle custom_issue
echo -e "${CYAN}📦 2. Vérification du rôle custom_issue${NC}"
if [ -d "roles/custom_issue" ]; then
    echo -e "  ${GREEN}✓${NC} Rôle custom_issue présent"
    if [ -f "roles/custom_issue/tasks/main.yml" ]; then
        echo -e "  ${GREEN}✓${NC} tasks/main.yml"
    else
        echo -e "  ${RED}✗${NC} tasks/main.yml manquant"
    fi
    if [ -f "roles/custom_issue/templates/issue.j2" ]; then
        echo -e "  ${GREEN}✓${NC} templates/issue.j2"
    else
        echo -e "  ${RED}✗${NC} templates/issue.j2 manquant"
    fi
else
    echo -e "  ${RED}✗${NC} Rôle custom_issue manquant"
fi
echo ""

# Vérification des rôles externes
echo -e "${CYAN}🌐 3. Rôles externes installés${NC}"
if [ -d "roles/geerlingguy.nginx" ]; then
    echo -e "  ${GREEN}✓${NC} geerlingguy.nginx"
else
    echo -e "  ${RED}✗${NC} geerlingguy.nginx manquant"
fi
if [ -d "roles/geerlingguy.docker" ]; then
    echo -e "  ${GREEN}✓${NC} geerlingguy.docker"
else
    echo -e "  ${RED}✗${NC} geerlingguy.docker manquant"
fi
echo ""

# Test de syntaxe
echo -e "${CYAN}📝 4. Vérification de la syntaxe${NC}"
if ansible-playbook sync_time.yml --syntax-check > /dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} sync_time.yml"
else
    echo -e "  ${RED}✗${NC} sync_time.yml - Erreur de syntaxe"
fi

if ansible-playbook create_issue.yml --syntax-check > /dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} create_issue.yml"
else
    echo -e "  ${RED}✗${NC} create_issue.yml - Erreur de syntaxe"
fi
echo ""

# Test de connectivité
echo -e "${CYAN}🔌 5. Test de connectivité${NC}"
if ansible -i inventory all -m ping > /dev/null 2>&1; then
    echo -e "  ${GREEN}✓${NC} Tous les hosts accessibles"
else
    echo -e "  ${RED}✗${NC} Problème de connectivité"
fi
echo ""

# Structure finale
echo -e "${CYAN}🌳 6. Structure complète du lab${NC}"
tree -L 3 -I '__pycache__'
echo ""

echo -e "${BLUE}================================================================${NC}"
echo -e "${GREEN}✅ VÉRIFICATION TERMINÉE${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""
echo -e "${YELLOW}💡 Pour exécuter les playbooks :${NC}"
echo "  • ansible-playbook -i inventory sync_time.yml"
echo "  • ansible-playbook -i inventory create_issue.yml"
echo ""
