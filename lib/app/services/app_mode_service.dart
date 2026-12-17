// lib/app/services/app_mode_service.dart
//
// Monmedia comporte deux « coquilles » : Monmedia (chaînes, médias, lives) et
// Blowmusic (module musique/radio/vidéo 24h/24, thème rouge). Ce service mémorise la
// coquille active (ciblage pub, catégorie de notifications, routes d'accueil).

import 'package:get_storage/get_storage.dart';
import 'package:monmedia/app/data/models/user.dart';
import 'package:monmedia/app/globals/index.dart';
import 'package:monmedia/app/services/dio.services.dart';
import 'package:monmedia/app/constants/index.dart';

enum AppMode { monmedia, blowMusic }

class AppModeService {
  AppModeService._();

  static const _values = {
    AppMode.monmedia: 'monmedia',
    AppMode.blowMusic: 'blowmusic',
  };

  static AppMode get current {
    final raw = GetStorage().read<String>(kAppModeStorageKey);
    if (raw == _values[AppMode.blowMusic] && isBlowMusicActivated) {
      return AppMode.blowMusic;
    }
    return AppMode.monmedia;
  }

  static bool get isBlowMusic => current == AppMode.blowMusic;

  static Future<void> setMode(AppMode mode) async {
    await GetStorage().write(kAppModeStorageKey, _values[mode]);
  }

  /// Route du shell principal de la coquille courante.
  static String get homeRoute =>
      current == AppMode.blowMusic ? '/blowmusic/home' : '/home';

  /// Destination après connexion / ouverture : toujours l'accueil Monmedia
  /// (Blowmusic s'ouvre depuis la barre du bas ou la liste des médias).
  /// La complétion du profil n'est pas bloquante (bannière + bottom sheet).
  static String get postAuthRoute => '/home';

  /// Recharge l'utilisateur (/auth/me) puis renvoie la route d'arrivée.
  static Future<String> resolvePostAuthRoute() async {
    try {
      final res = await RequestService().get('/auth/me');
      final data = res.data?['data']?['user'];
      if (data is Map<String, dynamic>) activeUser.value = User.fromJson(data);
    } catch (_) {}
    return postAuthRoute;
  }
}
