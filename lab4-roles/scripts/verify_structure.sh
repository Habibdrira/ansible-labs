#!/bin/bash

# Script de vérification de la structure du projet
# Vérifie que tous les fichiers nécessaires sont présents

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║         VÉRIFICATION DE LA STRUCTURE DU PROJET                 ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

PROJECT_ROOT="$HOME/apache-basic-playbook"
ERRORS=0

# Fonction pour vérifier un fichier
check_file() {
    local filepath="$1"
    local description="$2"
    
    if [ -f "$filepath" ]; then
        echo "  ✓ $description"
    else
        echo "  ✗ $description (MANQUANT)"
        ((ERRORS++))
    fi
}

# Fonction pour vérifier un dossier
check_dir() {
    local dirpath="$1"
    local description="$2"
    
    if [ -d "$dirpath" ]; then
        echo "  ✓ $description"
    else
        echo "  ✗ $description (MANQUANT)"
        ((ERRORS++))
    fi
}

echo "Répertoire du projet : $PROJECT_ROOT"
echo ""

if [ ! -d "$PROJECT_ROOT" ]; then
    echo "❌ Le répertoire du projet n'existe pas !"
    exit 1
fi

cd "$PROJECT_ROOT" || exit 1

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Fichiers racine"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "$PROJECT_ROOT/inventory" "inventory"
check_file "$PROJECT_ROOT/site.yml" "site.yml"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Structure des dossiers"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_dir "$PROJECT_ROOT/roles" "roles/"
check_dir "$PROJECT_ROOT/roles/apache-simple" "roles/apache-simple/"
check_dir "$PROJECT_ROOT/roles/apache-simple/defaults" "roles/apache-simple/defaults/"
check_dir "$PROJECT_ROOT/roles/apache-simple/vars" "roles/apache-simple/vars/"
check_dir "$PROJECT_ROOT/roles/apache-simple/tasks" "roles/apache-simple/tasks/"
check_dir "$PROJECT_ROOT/roles/apache-simple/handlers" "roles/apache-simple/handlers/"
check_dir "$PROJECT_ROOT/roles/apache-simple/templates" "roles/apache-simple/templates/"
check_dir "$PROJECT_ROOT/scripts" "scripts/"
check_dir "$PROJECT_ROOT/docs" "docs/"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Fichiers du rôle apache-simple"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "$PROJECT_ROOT/roles/apache-simple/defaults/main.yml" "defaults/main.yml"
check_file "$PROJECT_ROOT/roles/apache-simple/vars/main.yml" "vars/main.yml"
check_file "$PROJECT_ROOT/roles/apache-simple/tasks/main.yml" "tasks/main.yml"
check_file "$PROJECT_ROOT/roles/apache-simple/handlers/main.yml" "handlers/main.yml"
check_file "$PROJECT_ROOT/roles/apache-simple/templates/index.html.j2" "templates/index.html.j2"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Scripts utilitaires"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
check_file "$PROJECT_ROOT/scripts/test_apache_final.sh" "test_apache_final.sh"
check_file "$PROJECT_ROOT/scripts/rapport_final_tp.sh" "rapport_final_tp.sh"
check_file "$PROJECT_ROOT/scripts/rapport_deploiement.sh" "rapport_deploiement.sh"
check_file "$PROJECT_ROOT/scripts/verify_structure.sh" "verify_structure.sh"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Résumé"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if [ $ERRORS -eq 0 ]; then
    echo "  🎉 STRUCTURE COMPLÈTE ET VALIDE !"
    echo "  ✅ Tous les fichiers nécessaires sont présents."
    exit 0
else
    echo "  ⚠️  STRUCTURE INCOMPLÈTE"
    echo "  ✗ $ERRORS erreur(s) détectée(s)"
    exit 1
fi
