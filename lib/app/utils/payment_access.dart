// lib/app/utils/payment_access.dart
//
// Règle UNIQUE « faut-il montrer du paiement dans l'app ? ».
//
//  • Super Admin connecté : il a accès à tous les contenus (le serveur renvoie
//    can_read / has_access = true) et on ne lui demande de payer NULLE PART :
//    ni prix, ni « S'abonner », ni ticket de direct.
//  • iOS avec `skipPaymentsOnIos = true` (soumission App Store sans achats) :
//    aucun prix, aucun bouton d'abonnement / d'achat, aucun texte « dès X F ».
//    Les contenus sont servis comme lisibles par le serveur (voir l'option
//    « Mode iOS sans paiement » du tableau de bord).
//
// Android / Web ne sont JAMAIS concernés par `skipPaymentsOnIos`.

import 'package:monmedia/app/constants/index.dart';
import 'package:monmedia/app/globals/index.dart';

/// Vrai si l'utilisateur connecté est Super Admin.
bool get isSuperAdminUser => activeUser.value.isSuperAdmin;

/// Vrai quand AUCUN élément de paiement ne doit être affiché ni déclenché.
bool get paymentsHidden => shouldSkipPayments || isSuperAdminUser;
