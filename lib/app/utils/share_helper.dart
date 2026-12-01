import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:monmedia/app/themes/app_theme.dart';

/// Domaine public des liens de partage : https://monmedia.bj/m/{type}/{id}
/// Résolu côté serveur (ShareController) : aperçu Open Graph, ouverture de l'app si elle
/// est installée, sinon page « Télécharger Monmedia » (le contenu s'ouvre au 1er lancement).
const String kShareHost = 'https://monmedia.bj';

/// Types de liens gérés (identiques côté serveur ShareController / AppLinkRouter) :
/// media · short · article · channel (chaîne) · bm_track · bm_playlist · bm_live.
class ShareHelper {
  static String buildLink(String type, String id) => '$kShareHost/m/$type/$id';

  /// Texte riche pour un partage HORS de l'app (WhatsApp, SMS…) : titre, description, lien
  /// et invitation à télécharger l'application.
  static String buildExternalText({
    required String title,
    String? subtitle,
    required String link,
  }) {
    final b = StringBuffer('📣 $title');
    if (subtitle != null && subtitle.trim().isNotEmpty) {
      final s = subtitle.trim();
      b.write('\n\n${s.length > 140 ? '${s.substring(0, 140)}…' : s}');
    }
    b.write('\n\n👉 $link');
    b.write('\n\n📲 Ouvre-le dans Monmedia — télécharge l\'application si tu ne l\'as pas encore.');
    return b.toString();
  }

  /// Texte court pour un message INTERNE (conversation / canal) : le lien est rendu en carte.
  static String buildInternalText(String title, String link) => '$title\n$link';

  static void showShareSheet(
    BuildContext context, {
    required String title,
    String? subtitle,
    required String type,
    required String id,
    String? imageUrl,
  }) {
    final link = buildLink(type, id);
    Get.bottomSheet(
      _ShareSheet(title: title, subtitle: subtitle, link: link, type: type, imageUrl: imageUrl),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  /// Raccourci : partage direct hors app (sans feuille).
  static Future<void> shareExternal({
    required String title,
    String? subtitle,
    required String type,
    required String id,
  }) {
    final link = buildLink(type, id);
    return SharePlus.instance.share(
      ShareParams(text: buildExternalText(title: title, subtitle: subtitle, link: link)),
    );
  }
}

extension _Tx on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get bg => isDark ? const Color(0xFF0D0D0D) : Colors.white;
  Color get inputBg => isDark ? Colors.white10 : Colors.grey.shade100;
  Color get primary => Theme.of(this).textTheme.bodyLarge!.color!;
  Color get subtle => Theme.of(this).hintColor;
}

class _ShareSheet extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String link;
  final String type;
  final String? imageUrl;
  const _ShareSheet({
    required this.title,
    this.subtitle,
    required this.link,
    required this.type,
    this.imageUrl,
  });

  Widget _row(
    BuildContext c, {
    required IconData icon,
    required String label,
    required String hint,
    required VoidCallback onTap,
    Color? color,
  }) {
    final col = color ?? GPTheme.primaryColor;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: col.withValues(alpha: 0.12),
        child: Icon(icon, color: col),
      ),
      title: Text(label, style: TextStyle(color: c.primary, fontWeight: FontWeight.w700)),
      subtitle: Text(hint, style: TextStyle(color: c.subtle, fontSize: 12)),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: BoxDecoration(
        color: context.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                if (imageUrl != null && imageUrl!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl!,
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Partager',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: context.primary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: context.subtle, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _row(
              context,
              icon: Icons.ios_share_rounded,
              label: 'Partager hors de l\'app',
              hint: 'WhatsApp, SMS, réseaux… avec lien de téléchargement',
              onTap: () {
                Get.back();
                SharePlus.instance.share(
                  ShareParams(
                    text: ShareHelper.buildExternalText(
                      title: title,
                      subtitle: subtitle,
                      link: link,
                    ),
                  ),
                );
              },
            ),
            _row(
              context,
              icon: Icons.link_rounded,
              label: 'Copier le lien',
              hint: link,
              color: Colors.blueGrey,
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: link));
                Get.back();
                Get.snackbar(
                  'Lien copié',
                  link,
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(12),
                  duration: const Duration(seconds: 2),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
