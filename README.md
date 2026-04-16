# 🖥️ Helpdesk IT — Système de gestion de tickets

Application Python complète de gestion de tickets de support informatique,
avec envoi automatique d'emails (confirmation, assignation, résolution).

---

## 📁 Structure du projet

```
helpdesk/
├── config.py        ← Paramètres SMTP, techniciens, catégories
├── storage.py       ← Gestion des tickets (JSON)
├── mailer.py        ← Envoi d'emails HTML (smtplib)
├── app.py           ← Interface graphique Tkinter
├── cli.py           ← Interface terminal (sans GUI)
├── setup.sh         ← Script d'installation (venv)
├── data/
│   └── tickets.json ← Base de données des tickets
└── README.md
```

---

## ⚙️ Installation

```bash
chmod +x setup.sh
./setup.sh
source venv/bin/activate
```

---

## 🔧 Configuration SMTP (config.py)

### Gmail (recommandé)
1. Activez la validation en 2 étapes sur votre compte Google
2. Allez sur https://myaccount.google.com/apppasswords
3. Créez un "Mot de passe d'application"
4. Renseignez dans config.py :

```python
SMTP_USER     = "votre.email@gmail.com"
SMTP_PASSWORD = "xxxx xxxx xxxx xxxx"   # 16 caractères
```

### Autre fournisseur SMTP
```python
SMTP_HOST = "mail.entreprise.com"
SMTP_PORT = 587          # ou 465 pour SSL
```

---

## 🚀 Lancement

```bash
# Interface graphique (recommandé)
python app.py

# Interface terminal (si tkinter non disponible)
python cli.py
```

---

## 📧 Emails envoyés automatiquement

| Événement | Destinataire | Contenu |
|-----------|-------------|---------|
| Nouveau ticket | Utilisateur | Confirmation avec numéro #TKT-XXX |
| Assignation | Technicien | Détails du ticket + infos utilisateur |
| Résolution | Utilisateur | Rapport complet + historique + durée |
| Tous événements | IT Dept. | Notification interne |

---

## 🎯 Fonctionnalités

- ✅ Numérotation automatique `#TKT-001`, `#TKT-002`…
- ✅ Horodatage complet (création, assignation, résolution)
- ✅ Durée de résolution calculée automatiquement
- ✅ Emails HTML responsive avec tableau de bord
- ✅ Historique complet de chaque ticket
- ✅ Assignation automatique aléatoire aux techniciens
- ✅ 8 catégories IT + 4 niveaux de priorité
- ✅ Stockage JSON persistant
- ✅ Interface Tkinter + CLI terminal

---

## 🛠️ Technologies

| Module | Usage |
|--------|-------|
| `smtplib` | Connexion SMTP et envoi |
| `email.mime.multipart` | Construction emails HTML |
| `json` | Stockage des tickets |
| `tkinter` + `ttk` | Interface graphique |
| `datetime` | Horodatage et calcul de durée |
| `threading` | Envoi async (non-bloquant) |
| `venv` | Environnement virtuel isolé |

---

## 📌 Exemple de ticket JSON

```json
{
  "id": "TKT-001",
  "user_name": "Jean Dupont",
  "user_email": "jean.dupont@entreprise.com",
  "category": "Réseau / Connexion",
  "priority": "Haute",
  "subject": "Impossible d'accéder au VPN",
  "description": "Depuis ce matin, je ne peux plus...",
  "status": "Résolu",
  "technician": {"name": "Alice Martin", "email": "alice@...", "specialite": "Réseau"},
  "created_at": "2026-04-12T09:15:00",
  "resolved_at": "2026-04-12T11:42:00",
  "resolution": "Mise à jour du client VPN effectuée.",
  "history": [...]
}
```
