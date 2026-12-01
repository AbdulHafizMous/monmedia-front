// lib/app/modules/home/bindings/home_binding.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:monmedia/app/modules/home/controllers/home_controller.dart';
import 'package:monmedia/app/modules/notifs/views/notifs_view.dart';
import 'package:monmedia/app/modules/profile/controllers/profile_controller.dart';
import 'package:monmedia/app/modules/profile/views/profile_view.dart';
import 'package:monmedia/app/modules/social_about/views/social_about_view.dart';
import 'package:monmedia/app/modules/social_link/views/social_link_view.dart';
import 'package:monmedia/app/modules/social_premium/views/social_premium_view.dart';
import 'package:monmedia/app/modules/space/views/spaces_list_view.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<ProfileController>(() => ProfileController());

    // ── Registre des pages internes du shell ───────────────────────────────
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!Get.isRegistered<HomeController>()) return;
      final ctrl = Get.find<HomeController>();

      ctrl.registerPage('/profile', (_) => const ProfileView());
      ctrl.registerPage('/home/spaces', (_) => const SpacesListView());
      ctrl.registerPage('/notifs', (_) => const NotifsView());

      // Pages fixes du drawer
      ctrl.registerPage('/social-premium', (_) => const SocialPremiumView());
      ctrl.registerPage('/social-link', (_) => const SocialLinkView());
      ctrl.registerPage('/social-about', (_) => const SocialAboutView());
    });
  }
}
