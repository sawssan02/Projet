# 📦 GUIDE D'INSTALLATION DU MODULE OPEN ACADEMY DANS ODOO

## 🎯 Prérequis

- Odoo 13 ou version supérieure installé
- Accès administrateur à l'instance Odoo
- Python 3.6+ (pour Odoo 13)

---

## 📋 MÉTHODE 1 : Installation via l'interface Odoo (Recommandée)

### Étape 1 : Copier le module dans le répertoire Odoo

1. **Trouver le répertoire des modules Odoo :**
   - Par défaut : `C:\Program Files\Odoo\addons\` (Windows)
   - Ou : `C:\odoo\addons\` (installation personnalisée)
   - Ou : `C:\Users\VotreNom\odoo\addons\`

2. **Copier le module :**
   ```powershell
   # Depuis PowerShell, copiez le dossier Open-Academy-Module
   Copy-Item -Path "C:\Users\sawssan\Open-Academy-Module" -Destination "C:\odoo\addons\openacademy" -Recurse
   ```
   
   **OU** copiez manuellement le dossier `Open-Academy-Module` vers le répertoire `addons` d'Odoo et renommez-le en `openacademy`

### Étape 2 : Redémarrer le serveur Odoo

```powershell
# Arrêter le serveur Odoo (Ctrl+C dans le terminal)
# Puis redémarrer
cd C:\odoo
python odoo-bin -c odoo.conf
```

### Étape 3 : Mettre à jour la liste des applications

1. Connectez-vous à Odoo en tant qu'administrateur
2. Allez dans **Applications** (ou **Apps**)
3. Cliquez sur **Mettre à jour la liste des applications** (en haut à droite)
4. Attendez que la mise à jour soit terminée

### Étape 4 : Activer le mode développeur (si nécessaire)

1. Allez dans **Paramètres** (Settings)
2. Activez le **Mode développeur** :
   - En bas de la page, cliquez sur "Activer le mode développeur"
   - Ou ajoutez `?debug=1` à l'URL : `http://localhost:8069?debug=1`

### Étape 5 : Installer le module

1. Allez dans **Applications** (ou **Apps**)
2. Cliquez sur **Mettre à jour la liste des applications** si ce n'est pas déjà fait
3. Recherchez **"Open Academy"** dans la barre de recherche
4. Cliquez sur le module **Open Academy**
5. Cliquez sur le bouton **Installer**

### Étape 6 : Accéder au module

Une fois installé, vous verrez le menu **"Open Academy"** dans le menu principal d'Odoo.

---

## 📋 MÉTHODE 2 : Installation via ligne de commande

### Étape 1 : Copier le module (comme ci-dessus)

### Étape 2 : Installer via la ligne de commande

```powershell
# Arrêter le serveur Odoo d'abord, puis :
cd C:\odoo
python odoo-bin -c odoo.conf -u openacademy -d votre_base_de_donnees
```

Ou pour installer directement :
```powershell
python odoo-bin -c odoo.conf -i openacademy -d votre_base_de_donnees
```

---

## 🔍 VÉRIFICATION DE L'INSTALLATION

### Vérifier que le module est bien copié :

```powershell
# Vérifier que le dossier existe
Test-Path "C:\odoo\addons\openacademy"

# Vérifier le contenu
Get-ChildItem "C:\odoo\addons\openacademy"
```

### Vérifier dans Odoo :

1. Allez dans **Applications** → **Apps**
2. Recherchez "Open Academy"
3. Le module doit apparaître avec le statut **"Installé"**

---

## 🐛 RÉSOLUTION DE PROBLÈMES

### Problème 1 : Le module n'apparaît pas dans la liste

**Solutions :**
- Vérifiez que le module est dans le bon répertoire (`addons`)
- Vérifiez que le nom du dossier est `openacademy` (sans espaces, en minuscules)
- Vérifiez le fichier `__manifest__.py` existe et est valide
- Redémarrez le serveur Odoo
- Mettez à jour la liste des applications

### Problème 2 : Erreur lors de l'installation

**Solutions :**
- Vérifiez les logs Odoo pour voir l'erreur exacte
- Vérifiez que toutes les dépendances sont installées (`base`, `board`)
- Activez le mode développeur pour voir plus de détails
- Vérifiez les permissions du dossier

### Problème 3 : Le menu n'apparaît pas

**Solutions :**
- Vérifiez que le module est bien installé (pas seulement chargé)
- Videz le cache du navigateur
- Rechargez la page (F5)
- Vérifiez les droits d'accès de l'utilisateur

### Problème 4 : Erreurs de syntaxe Python

**Solutions :**
- Vérifiez la version de Python (Odoo 13 nécessite Python 3.6+)
- Vérifiez que tous les fichiers Python sont valides :
  ```powershell
  python -m py_compile addons\openacademy\models\*.py
  ```

---

## 📍 EMPLACEMENTS COURANTS D'ODOO

### Windows :
- `C:\Program Files\Odoo\addons\`
- `C:\odoo\addons\`
- `C:\Users\VotreNom\odoo\addons\`
- `C:\Program Files (x86)\Odoo\addons\`

### Linux :
- `/usr/lib/python3/dist-packages/odoo/addons/`
- `/opt/odoo/addons/`
- `~/odoo/addons/`

### Docker :
- Le module doit être monté dans le volume `/mnt/extra-addons/` ou similaire

---

## 🚀 DÉMARRAGE RAPIDE

### Si Odoo est déjà installé :

```powershell
# 1. Copier le module
Copy-Item -Path "C:\Users\sawssan\Open-Academy-Module" -Destination "C:\odoo\addons\openacademy" -Recurse

# 2. Redémarrer Odoo (arrêter avec Ctrl+C puis relancer)
cd C:\odoo
python odoo-bin -c odoo.conf

# 3. Dans l'interface Odoo :
#    - Applications → Mettre à jour la liste
#    - Rechercher "Open Academy"
#    - Installer
```

---

## ✅ APRÈS L'INSTALLATION

Une fois installé, vous pourrez :

1. **Voir le menu "Open Academy"** dans le menu principal
2. **Créer des cours** via Open Academy → Courses
3. **Créer des sessions** via Open Academy → Sessions
4. **Utiliser le workflow d'approbation** avec les boutons dans les formulaires
5. **Inscrire des participants** via le wizard
6. **Voir les données de démo** si installé en mode démo

---

## 📞 BESOIN D'AIDE ?

Si vous rencontrez des problèmes :
1. Vérifiez les logs Odoo dans le terminal
2. Activez le mode développeur pour plus de détails
3. Vérifiez que tous les fichiers sont présents et valides
4. Consultez la documentation Odoo officielle

---

**Note :** Assurez-vous que le nom du dossier du module est exactement `openacademy` (tout en minuscules, sans espaces ni tirets) pour qu'Odoo le reconnaisse correctement.

