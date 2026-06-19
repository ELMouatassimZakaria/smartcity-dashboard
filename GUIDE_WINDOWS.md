# Guide de lancement du projet — Windows

Système intelligent de surveillance urbaine (backend Python + app Flutter).
Tu vas lancer **deux choses en parallèle** : le backend (l'IA) et l'application.
Garde **deux fenêtres de terminal** ouvertes côte à côte.

---

## 0. À installer une seule fois

1. **Python 3.12** (PAS la 3.13/3.14, elles posent des soucis avec l'IA)
   → https://www.python.org/downloads/release/python-3120/
   ⚠️ À l'installation, **coche la case « Add python.exe to PATH »** en bas.

2. **Git** → https://git-scm.com/download/win (laisse les options par défaut)

3. **Flutter SDK** → https://docs.flutter.dev/get-started/install/windows
   Suis le guide officiel, puis vérifie dans un terminal :
   ```
   flutter doctor
   ```

4. **Visual Studio Code** → https://code.visualstudio.com

> Le terminal sous Windows : ouvre **PowerShell** (menu Démarrer → tape "PowerShell").

---

## 1. Récupérer le projet

```powershell
git clone https://github.com/TON_PSEUDO/smartcity-backend.git
git clone https://github.com/TON_PSEUDO/smartcity-dashboard.git
```

---

## 2. Lancer le BACKEND (1re fenêtre PowerShell)

```powershell
cd smartcity-backend
py -3.12 -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
copy .env.example .env
uvicorn app.main:app --reload
```

Quelques précisions :
- Après `venv\Scripts\activate`, tu dois voir **(venv)** au début de la ligne.
- Le `pip install` est **long** (télécharge PyTorch + YOLO, 5-15 min). Normal.
- Au 1er lancement, Windows demandera peut-être l'**autorisation d'accéder à la caméra** → Autoriser.
- Quand tu vois `Uvicorn running on http://127.0.0.1:8000`, le backend tourne. **Laisse cette fenêtre ouverte.**

Pour vérifier : ouvre http://localhost:8000/docs dans le navigateur.

> ⚠️ Si une erreur rouge "ModuleNotFoundError" apparaît, c'est que (venv) n'était pas activé.
> Refais `venv\Scripts\activate` puis relance la dernière commande.

---

## 3. Lancer l'APPLICATION (2e fenêtre PowerShell)

Ouvre une **nouvelle** fenêtre PowerShell (laisse le backend tourner dans l'autre).

```powershell
cd smartcity-dashboard
flutter create .
flutter pub get
```

Puis lance l'app. Le plus simple sur Windows : **dans le navigateur Chrome** (aucun émulateur nécessaire) :
```powershell
flutter run -d chrome
```

> Sur émulateur Android, il faut remplacer `localhost` par `10.0.2.2` dans le fichier
> `lib/config.dart`. Sur Chrome / Windows desktop, ne touche à rien.

---

## 4. Se connecter

Identifiants : **admin** / **admin123** (déjà pré-remplis).

---

## 5. Voir une alerte (test)

Par défaut, une alerte ne se déclenche qu'à partir de 5 personnes.
Pour tester seule :
1. Arrête le backend (Ctrl + C dans sa fenêtre).
2. Ouvre `.env`, change `CROWD_PERSONS=5` en `CROWD_PERSONS=1`, sauvegarde.
3. Relance `uvicorn app.main:app --reload`.
4. Place-toi devant la webcam → l'alerte apparaît dans l'onglet **Alertes**.
5. Remets `CROWD_PERSONS=5` après le test.

---

## Rappels utiles

- **Toujours deux fenêtres** : une pour le backend, une pour Flutter.
- À chaque nouvelle fenêtre PowerShell pour le backend, refaire :
  `cd smartcity-backend` puis `venv\Scripts\activate`.
- Le backend doit tourner **pendant** que l'app est utilisée, sinon pas de données.
- Compte de test : admin / admin123.

En cas de blocage, note le message d'erreur exact (capture d'écran) — c'est ce qui permet de débloquer le plus vite.
