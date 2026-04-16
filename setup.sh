#!/bin/bash
# ============================================================
#  setup.sh  —  Installation du projet Helpdesk IT
# ============================================================

set -e

echo ""
echo "╔══════════════════════════════════════════════════╗"
echo "║       🖥️   HELPDESK IT — Installation            ║"
echo "╚══════════════════════════════════════════════════╝"
echo ""

# 1. Créer l'environnement virtuel
echo "  [1/4]  Création de l'environnement virtuel (venv)…"
python3 -m venv venv
echo "         ✅  venv créé."

# 2. Activer et installer les dépendances
echo "  [2/4]  Installation des dépendances…"
source venv/bin/activate
pip install --upgrade pip --quiet
# Les modules utilisés sont tous de la bibliothèque standard Python :
# smtplib, email, json, sqlite3, tkinter, datetime, threading
echo "         ✅  Dépendances prêtes (modules stdlib uniquement)."

# 3. Créer le dossier data/
echo "  [3/4]  Création du dossier de données…"
mkdir -p data
echo "         ✅  Dossier data/ créé."

# 4. Vérifier Python et tkinter
echo "  [4/4]  Vérification de l'environnement…"
python3 -c "import tkinter; print('         ✅  tkinter disponible.')" 2>/dev/null \
  || echo "         ⚠️   tkinter non disponible — utilisez cli.py à la place."
python3 -c "import smtplib; print('         ✅  smtplib disponible.')"
python3 -c "import json; print('         ✅  json disponible.')"

echo ""
echo "  ══════════════════════════════════════════════════"
echo "  ✅  Installation terminée !"
echo ""
echo "  ⚠️  Avant de lancer l'application :"
echo "     Ouvrez config.py et renseignez :"
echo "       - SMTP_USER       → votre adresse Gmail"
echo "       - SMTP_PASSWORD   → mot de passe d'application Gmail"
echo "       - TECHNICIANS     → emails réels des techniciens"
echo ""
echo "  🚀  Lancement :"
echo "     source venv/bin/activate"
echo "     python app.py          # Interface graphique (Tkinter)"
echo "     python cli.py          # Interface terminal (CLI)"
echo "  ══════════════════════════════════════════════════"
echo ""
