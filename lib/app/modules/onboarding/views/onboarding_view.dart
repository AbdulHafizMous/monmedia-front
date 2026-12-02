import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:monmedia/app/components/primary_button.dart';
import 'package:monmedia/app/constants/index.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/onboarding_controller.dart';

/// Écran d'accueil (fond dégradé Monmedia). Le choix du module (Monmedia /
/// Blowmusic) : l'accueil Monmedia s'ouvre toujours en premier après la
/// connexion ; cet écran mène simplement au login.
class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  Future<void> _openCgu() async {
    final uri = Uri.parse('$WEBSITE_URL/cgu');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _buildCguNotice() {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'En continuant, vous acceptez nos',
            style: TextStyle(color: Colors.white70, fontSize: 11.5),
          ),
          InkWell(
            onTap: _openCgu,
            child: Text(
              'Conditions Générales d\'Utilisation',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                fontSize: 10.5,
              ),
            ),
          ),
          Text('.', style: TextStyle(color: Colors.white70, fontSize: 11.5)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF303880), Color(0xFF1E2560), Color(0xFF6A1FB5)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child: Image.asset(LOGO_STACK_BLANC, width: 260),
            ),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: PrimaryButton(
                    text: "Démarrer",
                    callback: () => Get.offNamed("/login"),
                  ),
                ),
              ],
            ),
            _buildCguNotice(),
            const SizedBox(height: 65),
          ],
        ),
      ),
    );
  }
}
