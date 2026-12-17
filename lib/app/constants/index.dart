import 'package:flutter/foundation.dart';

const LOGO_NAV = 'assets/images/monmedia_logo_blanc.png';
const LOGO_NAV_Dark_Club = 'assets/images/monmedia_logo.png';
const LOGO_STACK = 'assets/images/monmedia_logo_stack.png';
const LOGO_STACK_BLANC = 'assets/images/monmedia_logo_stack_blanc.png';
const LOGO_PIXEL = 'assets/images/icon.png';
const LOGO = 'assets/images/icon.png';
// const API_IP = "localhost";
// const API_URL = "http://$API_IP:8000/api";
const API_IP = "monmedia.bj";
const API_URL = "https://monmedia.bj/api";
// Site web (pages légales : /cgu, /politique-de-confidentialite...).
const String WEBSITE_URL = "https://monmedia.bj";
const PUSHER_API_KEY = "0fe44ac921bf1cf4b22e";
const PUSHER_API_CLUSTER = "eu";
// Clé PUBLIQUE Moneroo (paiement en Mobile Money / carte). Anciennement
// nommée FEEX_API_KEY (résidu d'une intégration FeexPay antérieure, jamais
// renommée lors du passage à KKiaPay, puis à Moneroo) — clarifié ici.
//
// Moneroo ne fournit qu'UNE seule clé API (pas de séparation publique/
// privée comme KKiaPay) — c'est celle-ci, utilisée ici uniquement pour le
// widget de paiement in-app (Android/non-iOS). La vérification du paiement
// est de toute façon toujours refaite côté serveur avec la clé secrète
// (voir MONEROO_SECRET_KEY / PaymentService côté backend) avant d'activer
// quoi que ce soit — cette clé ne permet donc pas, à elle seule, de créditer
// un compte. À remplacer par la vraie clé Moneroo (tableau de bord Moneroo).



// ══════════════════════════════════════════════════════════════════════════
// PAYWALL : paiement natif in-app vs redirection web
// true  -> paiement externalisé (redirection vers monmedia.bj)
// false -> paiement natif dans l'app (FeexPay)
// Voir note importante envoyée en chat : à elle seule, cette bascule
// ne règle PAS le rejet Apple Guideline 3.1.1. Ne PAS activer `false`
// sur un build iOS destiné à l'App Store tant que ce point n'est pas
// clarifié avec Apple (IAP requis, ou fonctionnalité retirée sur iOS).
// ══════════════════════════════════════════════════════════════════════════
const bool useExternalPaywall = false;

// ══════════════════════════════════════════════════════════════════════════
// REVENUECAT (Apple In-App Purchase — Guideline 3.1.1)
// Utilisé UNIQUEMENT sur iOS, quel que soit `useExternalPaywall`.
// Remplace par ta vraie clé publique API iOS depuis le dashboard RevenueCat.
// ══════════════════════════════════════════════════════════════════════════
const String REVENUECAT_IOS_API_KEY = "appl_PWZcuaTWEDfdfWQSLjWXOpPqTCy";

// ══════════════════════════════════════════════════════════════════════════
// SOUMISSION APP STORE SANS MÉDIAS (Espaces)
// true  -> masque l'onglet "Espaces" (bottom nav / drawer) et le menu
//          "Premium" (abonnement), démarre l'app sur "Social".
// false -> affichage normal, tout est visible.
// À repasser à false une fois la review Apple validée.
// ══════════════════════════════════════════════════════════════════════════
const bool skipMediaOnIos = false;

// ══════════════════════════════════════════════════════════════════════════
// SOUMISSION APP STORE AVEC MÉDIAS MAIS SANS PAIEMENTS (iOS uniquement)
// Indépendant de `skipMediaOnIos` : permet de soumettre une version qui
// contient les médias mais ni abonnements, ni packs, ni achats de vidéos.
// true  -> sur iOS : menu Premium masqué, aucun écran/bouton de paiement,
//          tous les points d'entrée d'achat sont bloqués.
// false -> comportement normal (RevenueCat sur iOS).
// Android / Web ne sont JAMAIS concernés.
// ══════════════════════════════════════════════════════════════════════════
const bool skipPaymentsOnIos = true;

bool get shouldSkipPayments =>
    // true;
    skipPaymentsOnIos && !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

const String paymentsUnavailableMessage =
    "Les achats ne sont pas disponibles dans cette version de l'application.";

bool isPlatformiOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

/// Version effective à utiliser partout dans le code : le flag ci-dessus ne
/// doit JAMAIS masquer quoi que ce soit sur Android/Web — uniquement sur
/// iOS, quelle que soit la valeur de `skipMediaOnIos`.
// const bool shouldSkipMedia = true;
//
bool get shouldSkipMedia =>
    skipMediaOnIos && !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

// ══════════════════════════════════════════════════════════════════════════
// DEBUG IAP (RevenueCat) — écran de diagnostic accessible par appui long sur
// le logo de l'écran Premium.
// true  -> écran de diagnostic actif (à utiliser uniquement pour déboguer).
// false -> désactivé complètement (à repasser avant la mise en prod finale).
// ══════════════════════════════════════════════════════════════════════════
const bool isDebuggingIap = false;

// Blowmusic (musique, radio, programmation vidéo 24h/24) : module intégré à Monmedia.
const bool isBlowMusicActivated = true;

// Logos / identité visuelle dédiés à Blowmusic (à remplacer par les vrais
// assets une fois livrés par le design : assets/images/blowmusic_*.png).
const String LOGO_BLOWMUSIC = 'assets/images/blowmusic_icon_blanc.png';
const String LOGO_BLOWMUSIC_NAV = 'assets/images/Logo_Blowmusic3.png';
const String LOGO_BLOWMUSIC_NAV_LIGHT = 'assets/images/Logo_Blowmusic3.png';

// Clé utilisée dans GetStorage pour retenir quelle application l'utilisateur
// a choisie ('monmedia' | 'blowmusic'). Voir AppModeService.
const String kAppModeStorageKey = 'app_mode';

// Chaînes de créateurs : abonnements / achats via Moneroo (Android, web).
// Sur iOS, l'achat de contenus numériques doit passer par StoreKit : les
// produits par chaîne ne sont pas encore déclarés, on informe l'utilisateur.
const String channelPaymentsIosMessage =
    "L'abonnement aux chaînes n'est pas encore disponible sur iOS. "
    'Rendez-vous sur Android ou sur le site pour vous abonner.';

// Identifiant client OAuth « Web » (Google Cloud / Firebase > Authentication >
// Google). Même valeur que `client_id` de type 3 dans google-services.json.
const String GOOGLE_WEB_CLIENT_ID = "420797591868-rae3mr57em6378hhfk83ppkjdn3gokii.apps.googleusercontent.com";
