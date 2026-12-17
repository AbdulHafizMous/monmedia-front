# Monmedia — application mobile (Flutter)

Application autonome : `com.maxafrica.monmedia`, nom affiché « Monmedia » (slogan « Tout ce que j'aime »), API `https://monmedia.bj/api`.
Elle contient toute la partie média de l'ancien Grandpublic, Blowmusic compris. Social, Club, Annonces/Shop, Crush, appels et Youwiiin ont été retirés.

## Contenu

- **Média** (écran d’accueil, sans barre du bas) : hub des chaînes, chaîne (vidéos, shorts, articles, lives), abonnement par chaîne (Moneroo / RevenueCat iOS), espaces, favoris, recherche, espace partenaire (Mes chaînes).
- **Blowmusic** : présenté dans la liste des médias (aucun menu en bas ni onglet dédié) ; ouvre sa propre coquille rouge `#F80030` : accueil, lecteur audio en arrière-plan, shows, playlists, direct, programmation vidéo 24h/24, mini-lecteur, tickets de direct. Aussi ouvert par les notifications `bm_*` et les liens de partage.
- Profil, notifications (filtres Média / Compte / Blowmusic), centres d'intérêt, pubs (bannières, plein écran d'entrée, interstitiels, natives, pré-roll), complétion de profil progressive.
- Charte : marine `#303880`, cyan `#00A8F0`, dégradé du logo (rose, violet, bleu, cyan). Logos dans `assets/images/` (monmedia_*, blowmusic_*).

## Moteur de pub et complétion de profil

- Module de ciblage envoyé au backend : `monmedia`, `blowmusic` ou `channels` (dans une chaîne). Écrans de bannière : `home`, `channels`, `channel`, `media`, `blowmusic`, `blowmusic_shows` (cohérents avec le dashboard Monmedia).
- Complétion de profil (champs envoyés à `POST /api/users/complete-profile`) : pays + téléphone + ville, date de naissance + genre, profession, centres d'intérêt. Ces champs servent au ciblage publicitaire.

## À remplacer avant de compiler (tout est marqué `A_REMPLACER`)

| Quoi | Où |
|---|---|
| Projet Firebase Monmedia (nouveau) | lancer `flutterfire configure --android-package-name=com.maxafrica.monmedia --ios-bundle-id=com.maxafrica.monmedia` : réécrit `lib/firebase_options.dart`, `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`, `firebase.json` |
| Connexion Google | activer Google dans Firebase > Authentication ; renseigner les empreintes SHA-1 / SHA-256 (debug et release) dans l'app Android ; copier le client ID « Web » dans `GOOGLE_WEB_CLIENT_ID` (`lib/app/constants/index.dart`) |
| iOS Google Sign-In | dans `ios/Runner/Info.plist` : `GIDClientID`, `GIDServerClientID`, et le schéma `com.googleusercontent.apps.…` (valeurs du nouveau `GoogleService-Info.plist`) |
| Clé Pusher | `PUSHER_API_KEY` / `PUSHER_API_CLUSTER` (`lib/app/constants/index.dart`) |
| RevenueCat iOS | `REVENUECAT_IOS_API_KEY` (`lib/app/constants/index.dart`) ; produits à déclarer dans App Store Connect |
| Signature Android | créer un keystore `android/monmedia-release.jks` et renseigner `android/key.properties` (sur Codemagic : keystore nommé `monmedia_keystore`) |
| Domaine | `API_URL`, `API_IP`, `WEBSITE_URL` (`lib/app/constants/index.dart`), hôte des intent-filters (`AndroidManifest.xml`), `kShareHost` (`lib/app/utils/share_helper.dart`), liens des stores (`lib/app/globals/index.dart`) |
| Réseaux sociaux | `lib/app/modules/pages/link_page.dart` (adresses supposées `monmedia.bj`) |
| E-mail de notification de build | `codemagic.yaml` |

Côté serveur : `.well-known/assetlinks.json` et `apple-app-site-association` du backend Monmedia utilisent `ANDROID_SHA256`, `IOS_TEAM_ID`, `IOS_BUNDLE_ID` de son `.env`.

## À recopier depuis votre ancien projet

Polices Gotham (non incluses, sous licence) dans `assets/fonts/` :
`gotham_black.otf`, `gotham_blackitalic.otf`, `gotham_light.otf`, `gotham_lightitalic.otf`, `gotham_book.otf`, `gotham_bookitalic.otf`.

Tous les logos et icônes utilisés (`assets/images/`, `assets/icons/`) sont fournis ; le bouton Google est dessiné en SVG intégré.

## Mise en route

```
flutter pub get
dart run flutter_native_splash:create     # splash natif
flutter run
```

Build : `flutter build appbundle --release` (Android) ; sur Mac `cd ios && pod install` puis `flutter build ipa --release`. Codemagic : `codemagic.yaml` (workflows `android-workflow` et `ios-workflow`, intégration App Store Connect « Monmedia App Store Connect »).

## Retiré

Social (tchat, canaux, Crush, modération), Club (promotions, carte, proximité, validations QR), Annonces/Shop, appels, Youwiiin, choix de module. Dépendances supprimées : cartes, géolocalisation, scanner/QR, WebRTC, enregistrement audio, Firebase Realtime Database, FeexPay, etc. Permissions Android/iOS caméra-micro-position réduites au strict nécessaire (caméra et photothèque pour la photo de profil).
