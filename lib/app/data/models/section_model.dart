// lib/app/data/models/section_model.dart

import 'package:monmedia/app/modules/channels/views/channels_hub_view.dart';
import 'package:flutter/material.dart';

class DrawerItem {
  final String title;
  final IconData icon;
  final String? route;
  final List<String> requiredRoles;

  /// Si renseigné, le menu ouvre ce lien dans le navigateur externe (au lieu
  /// de naviguer dans l'app). Utilisé pour renvoyer l'admin vers le site web.
  final String? externalUrl;

  const DrawerItem({
    required this.title,
    required this.icon,
    this.route,
    this.requiredRoles = const [],
    this.externalUrl,
  });
}

class SectionModel {
  final String title;
  final String description;
  final IconData icon;
  final String? route;
  final bool hasSub;
  final bool isLive;
  final Widget? page;
  final List<DrawerItem> drawerItems;

  const SectionModel({
    required this.title,
    required this.description,
    required this.icon,
    this.isLive = false,
    this.hasSub = false,
    this.page,
    this.route,
    this.drawerItems = const [],
  });
}

/// Sections du shell Monmedia : une seule (Média). Blowmusic est présenté
/// dans la liste des médias (ouvre sa propre coquille).
final sections = [
  SectionModel(
    title: "Média",
    description:
        "Tous les médias : presses en ligne, web TV, web radio, lives et créateurs à suivre.",
    icon: Icons.tv_rounded,
    hasSub: true,
    isLive: true,
    page: ChannelsHubView(),
    drawerItems: [
      DrawerItem(
        title: "Tous les médias",
        icon: Icons.grid_view_rounded,
        route: "/home/channels",
      ),
      DrawerItem(
        title: "Mes chaînes",
        icon: Icons.video_library_outlined,
        route: "/partner-channels",
        requiredRoles: ["Partner"],
      ),
      // La gestion (admin) se fait uniquement sur le site web : un seul bouton,
      // qui ouvre la page de connexion du site.
      DrawerItem(
        title: "Gérer sur le site web",
        icon: Icons.open_in_new_rounded,
        externalUrl: "https://monmedia.bj/login",
        requiredRoles: ["Admin", "Super Admin"],
      ),
    ],
  ),
];

/// Menus fixes du drawer (en plus des menus de la section active).
var fixedDrawerItems = <DrawerItem>[];
