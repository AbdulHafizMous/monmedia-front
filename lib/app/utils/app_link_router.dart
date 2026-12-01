import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:monmedia/app/data/models/space_model.dart';
import 'package:monmedia/app/modules/home/controllers/home_controller.dart';
import 'package:monmedia/app/modules/pages/vid_detail.dart';
import 'package:monmedia/app/services/app_mode_service.dart';
import 'package:monmedia/app/services/dio.services.dart';

/// Point d'entrée UNIQUE pour toute navigation déclenchée depuis l'extérieur
/// de l'app : tap sur une notification push, lien partagé ouvert (deep link
/// universel `https://monmedia.bj/m/{type}/{id}` ou schéma custom
/// `monmedia://{type}/{id}`).
class AppLinkRouter {
  /// [type] : media | short | article | channel | live | bm_track | bm_live |
  ///          bm_playlist | blowmusic
  static Future<void> route(
    String type, {
    String? id,
    Map<String, dynamic>? extra,
  }) async {
    try {
      switch (type) {
        case 'media':
        case 'short':
        case 'article':
          if (id == null) return;
          final res = await RequestService().get('/videos/$id');
          if (res.statusCode == 200) {
            final video = SpaceVideo.fromJson(res.data['data']);
            Get.to(() => VidDetail(video: video));
          }
          break;

        // Chaîne média (page chaîne).
        case 'channel':
          if (id == null) return;
          Get.toNamed('/channel/$id');
          break;

        // Blowmusic : bascule dans la coquille + bon onglet.
        case 'bm_track':
        case 'bm_live':
        case 'bm_playlist':
          await AppModeService.setMode(AppMode.blowMusic);
          Get.offAllNamed(
            '/blowmusic/home',
            arguments: {'tab': type == 'bm_live' ? 'live' : 'library'},
          );
          break;

        case 'blowmusic':
          await AppModeService.setMode(AppMode.blowMusic);
          Get.offAllNamed('/blowmusic/home');
          break;

        // Live : retour à l'accueil, la section Live apparaît d'elle-même
        // (polling) dans la catégorie concernée.
        case 'live':
          await AppModeService.setMode(AppMode.monmedia);
          if (Get.isRegistered<HomeController>()) {
            Get.find<HomeController>().goToSection(0, showToast: false);
          } else {
            Get.offAllNamed('/home');
          }
          break;

        default:
          debugPrint('AppLinkRouter: type inconnu "$type"');
      }
    } catch (e) {
      debugPrint('AppLinkRouter error: $e');
    }
  }

  /// Parse une URL de partage `https://monmedia.bj/m/{type}/{id}` ou un lien
  /// custom `monmedia://{type}/{id}` et route en conséquence.
  static Future<void> routeFromUri(Uri uri) async {
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    // https://monmedia.bj/m/media/12  → segments = ['m', 'media', '12']
    // monmedia://media/12             → le « host » est le type.
    final isWeb = uri.scheme == 'http' || uri.scheme == 'https';
    final all = <String>[
      if (!isWeb && uri.host.isNotEmpty) uri.host,
      ...segments,
    ];
    if (all.isEmpty) return;
    final parts = all.first == 'm' ? all.skip(1).toList() : all;
    if (parts.isEmpty) return;
    await route(parts[0], id: parts.length > 1 ? parts[1] : null);
  }

  /// Route à partir des données `data` d'un `RemoteMessage` FCM (ou d'un
  /// payload de notification locale).
  static Future<void> routeFromNotificationData(
    Map<String, dynamic> data,
  ) async {
    final type = data['type']?.toString();
    if (type == null) return;
    final id = data['media_id'] ?? data['channel_id'];
    await route(type, id: id?.toString(), extra: data);
  }
}
