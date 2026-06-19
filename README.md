# Tableau de bord — Surveillance urbaine (Flutter)

Application qui se connecte au backend FastAPI pour afficher les alertes
détectées par l'IA, en **temps réel**.

## Fonctionnalités
- Connexion sécurisée (JWT)
- Tableau de bord : compteurs + graphique de répartition (24 h)
- Liste des alertes **en direct** (WebSocket)
- Détail d'une alerte avec l'**image annotée** par YOLO
- Carte des caméras (OpenStreetMap, sans clé API)

---

## Prérequis
- **Flutter SDK** installé : https://docs.flutter.dev/get-started/install/macos
- Le **backend doit tourner** (`uvicorn app.main:app --reload`)

Vérifie l'installation :
```bash
flutter doctor
```

## Installation
Dans le dossier du projet :
```bash
flutter pub get
```

## Lancement (le plus simple : navigateur Chrome)
```bash
flutter run -d chrome
```
> `localhost` fonctionne directement, aucun émulateur nécessaire.

Autres cibles possibles :
```bash
flutter run -d macos      # application macOS de bureau
flutter devices           # voir les appareils disponibles
```

## Connexion
Identifiants de test : **admin** / **admin123** (déjà pré-remplis).

---

## ⚙️ Configurer l'adresse du serveur
Tout se règle dans **`lib/config.dart`** :

| Où l'app tourne | `baseUrl` à utiliser |
|-----------------|----------------------|
| Chrome / macOS / simulateur iOS | `http://localhost:8000` (par défaut) |
| Émulateur Android | `http://10.0.2.2:8000` |
| Téléphone physique (même Wi-Fi) | `http://<IP_DU_PC>:8000` |

## Structure du projet
```
lib/
├── main.dart              # point d'entrée
├── config.dart            # adresse du backend
├── theme.dart             # couleurs & styles
├── models/                # Alert, Camera, Stats
├── services/api.dart      # appels REST
├── providers/             # état (auth + alertes temps réel)
└── screens/               # login, dashboard, alertes, détail, carte
```

## Astuce démo soutenance
1. Lancer le backend, puis `flutter run -d chrome`.
2. Se connecter (admin / admin123).
3. Se placer devant la webcam → l'alerte apparaît **toute seule** dans l'onglet
   « Alertes » grâce au WebSocket. Effet garanti devant le jury.
