#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${BLUE}================================================================${NC}"
echo -e "${BLUE}🧪 TESTS LAB 6 : FIREWALL UFW${NC}"
echo -e "${BLUE}================================================================${NC}"
echo ""

# Test 1 : Syntaxe
echo -e "${CYAN}📝 Test 1 : Vérification de la syntaxe${NC}"
ansible-playbook site.yml --syntax-check
echo ""

# Test 2 : Connectivité
echo -e "${CYAN}🔌 Test 2 : Connectivité${NC}"
ansible all -m ping
echo ""

# Test 3 : Exécution avec tag base
echo -e "${CYAN}🏷️  Test 3 : Exécution avec tag 'base'${NC}"
read -p "Exécuter ? (o/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    ansible-playbook site.yml --tags base
fi
echo ""

# Test 4 : Exécution avec tag web
echo -e "${CYAN}🌐 Test 4 : Exécution avec tag 'web'${NC}"
read -p "Exécuter ? (o/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    ansible-playbook site.yml --tags web
fi
echo ""

# Test 5 : Exécution complète
echo -e "${CYAN}🚀 Test 5 : Exécution complète${NC}"
read -p "Exécuter ? (o/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    ansible-playbook site.yml
fi
echo ""

# Test 6 : Vérification des règles
echo -e "${CYAN}🔍 Test 6 : Vérification des règles UFW${NC}"
read -p "Vérifier ? (o/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    ansible all -m shell -a "ufw status numbered"
fi
echo ""

# Test 7 : Idempotence
echo -e "${CYAN}♻️  Test 7 : Test d'idempotence${NC}"
read -p "Tester ? (o/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Oo]$ ]]; then
    ansible-playbook site.yml
fi
echo ""

echo -e "${BLUE}================================================================${NC}"
echo -e "${GREEN}✅ TESTS TERMINÉS${NC}"
echo -e "${BLUE}================================================================${NC}"
